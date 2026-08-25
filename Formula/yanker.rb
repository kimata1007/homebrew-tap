class Yanker < Formula
  desc "Copy a command and its output to the clipboard, stdout and stderr together"
  homepage "https://github.com/kimata1007/yanker"
  url "https://github.com/kimata1007/yanker/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "68ccd4d75f34e1c536091cebe082c72d47c8bb70faf6a4b12ceb6e3f871b92de"
  license "MIT"
  head "https://github.com/kimata1007/yanker.git", branch: "main"

  def install
    pkgshare.install "yanker.plugin.zsh"
  end

  def caveats
    <<~EOS
      To activate yanker, add the following line to your .zshrc:
        source #{opt_pkgshare}/yanker.plugin.zsh
    EOS
  end

  test do
    # Sourcing the plugin must define the function, and running a command
    # through it must print the command line followed by its output.
    # The script goes through a file: passing it with -c would need the
    # newlines escaped for the shell.
    (testpath/"basic.zsh").write <<~ZSH
      YANKER_CLIPBOARD=cat
      source #{pkgshare}/yanker.plugin.zsh
      yanker echo hi
    ZSH
    assert_equal "$ echo hi\nhi", shell_output("zsh -f #{testpath}/basic.zsh").chomp

    # stderr has to be captured as well; that is the whole point of the tool.
    (testpath/"stderr.zsh").write <<~ZSH
      YANKER_CLIPBOARD=cat
      source #{pkgshare}/yanker.plugin.zsh
      yanker -o 'print -ru2 -- oops'
    ZSH
    assert_equal "oops", shell_output("zsh -f #{testpath}/stderr.zsh").chomp
  end
end
