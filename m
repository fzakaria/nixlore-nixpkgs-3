From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-magit-annex-20180715.1812 does not compile
Date: Mon, 06 Aug 2018 08:01:47 +0000
Message-ID: <44539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44539
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that new versions of this Emacs mode require `git` at compile time:

~~~
Generating autoloads for magit-annex.el...done
Wrote /nix/store/mg3rd1d6gxgjfrvljdw7363q43hqc0cg-emacs-magit-annex-20180715.1812/share/emacs/site-lisp/elpa/magit-annex-20180715.1812/magit-annex-autoloads.el
Wrote /nix/store/mg3rd1d6gxgjfrvljdw7363q43hqc0cg-emacs-magit-annex-20180715.1812/share/emacs/site-lisp/elpa/magit-annex-20180715.1812/magit-annex-autoloads.el
Checking /nix/store/mg3rd1d6gxgjfrvljdw7363q43hqc0cg-emacs-magit-annex-20180715.1812/share/emacs/site-lisp/elpa/magit-annex-20180715.1812...
Compiling /nix/store/mg3rd1d6gxgjfrvljdw7363q43hqc0cg-emacs-magit-annex-20180715.1812/share/emacs/site-lisp/elpa/magit-annex-20180715.1812/magit-annex-autoloads.el...
Compiling /nix/store/mg3rd1d6gxgjfrvljdw7363q43hqc0cg-emacs-magit-annex-20180715.1812/share/emacs/site-lisp/elpa/magit-annex-20180715.1812/magit-annex-pkg.el...
Compiling /nix/store/mg3rd1d6gxgjfrvljdw7363q43hqc0cg-emacs-magit-annex-20180715.1812/share/emacs/site-lisp/elpa/magit-annex-20180715.1812/magit-annex.el...
Done (Total of 1 file compiled, 2 skipped)
Searching for program: No such file or directory, git
~~~

I'm not sure how to fix that issue. Maybe someone else knows? @mdorman, maybe?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44539
