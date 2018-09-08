From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: init at version 17.9.10.82
Date: Sat, 08 Sep 2018 22:38:02 +0000
Message-ID: <29478.c419677399@nixpkgs.nixlore.dev>
In-Reply-To: <29478@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478#issuecomment-419677399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.29478&attempt_id=eb9eb50c-849d-42b7-b126-a8c9f425b5f4)

Attempted: roswell

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 lisp/helper.el lisp/init.lisp lisp/util.lisp lisp/util-swank.lisp lisp/locations.lisp lisp/patch-quicklisp.lisp lisp/system.lisp lisp/build.ros lisp/build-ros.lisp lisp/build-asd.lisp lisp/config.ros lisp/util-config.lisp lisp/emacs.ros lisp/fmt.ros lisp/get.ros lisp/git.ros lisp/hg.ros lisp/run.ros lisp/setup.ros lisp/shell.ros lisp/version.ros lisp/wait.ros lisp/delete.ros lisp/delete-dump.lisp lisp/delete-git.lisp lisp/delete-asdf.lisp lisp/delete-env.lisp lisp/dump.ros lisp/util-dump.lisp lisp/dump-ccl.lisp lisp/dump-clisp.lisp lisp/dump-cmucl.lisp lisp/dump-ecl.lisp lisp/dump-sbcl.lisp lisp/help.ros lisp/help-install.lisp lisp/help-options.lisp lisp/help-run.lisp lisp/init.ros lisp/init-default.lisp '/nix/store/67pzcm5dpqpac226n8g92xmck8b6pzhb-roswell-17.9.10.82/etc/roswell'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 lisp/init-env.lisp lisp/install.ros lisp/util-install.lisp lisp/util-install-quicklisp.lisp lisp/install+7zip.lisp lisp/install-abcl-bin.lisp lisp/install-allegro.lisp lisp/install-ccl-bin.lisp lisp/install-clasp.lisp lisp/install-clisp.lisp lisp/install-cmu-bin.lisp lisp/install-ecl.lisp lisp/install-quicklisp.lisp lisp/install-sbcl-bin.lisp lisp/install-sbcl.lisp lisp/install-slime.lisp lisp/install+externals-clasp.lisp lisp/install+ffcall.lisp lisp/install+msys2.lisp lisp/install+sigsegv.lisp lisp/install-asdf.lisp lisp/update.ros lisp/update-git.lisp lisp/update-hg.lisp lisp/update-quicklisp.lisp lisp/list.ros lisp/list-dump.lisp lisp/list-git.lisp lisp/list-installed.lisp lisp/list-versions.lisp lisp/list-asdf.lisp lisp/list-env.lisp lisp/template.ros lisp/util-template.lisp lisp/use.ros lisp/util-use.lisp lisp/use-asdf.lisp lisp/use-env.lisp lisp/which.ros '/nix/store/67pzcm5dpqpac226n8g92xmck8b6pzhb-roswell-17.9.10.82/etc/roswell'
make[2]: Leaving directory '/private/tmp/nix-build-roswell-17.9.10.82.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-roswell-17.9.10.82.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/67pzcm5dpqpac226n8g92xmck8b6pzhb-roswell-17.9.10.82/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/67pzcm5dpqpac226n8g92xmck8b6pzhb-roswell-17.9.10.82/bin
patching script interpreter paths in /nix/store/67pzcm5dpqpac226n8g92xmck8b6pzhb-roswell-17.9.10.82
/nix/store/67pzcm5dpqpac226n8g92xmck8b6pzhb-roswell-17.9.10.82
```
