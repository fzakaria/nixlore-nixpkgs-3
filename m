From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 23:50:33 +0000
Message-ID: <39940.c386470137@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386470137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=56f424e8-3126-4b26-9eae-50f1d60e00a1)

Attempted: gettext, stdenv

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.ICU

Partial log (click to expand)
```
/nix/store/arfps9lfd220wmrfsc0bfxnfvwi26a4m-gettext-0.19.8-doc/share/doc/gettext/examples/hello-tcl-tk/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cp5bk9wqg0s8y5w3xic1wqzbsjh0wf41-bash-4.4-p19/bin/sh"
/nix/store/arfps9lfd220wmrfsc0bfxnfvwi26a4m-gettext-0.19.8-doc/share/doc/gettext/examples/hello-perl/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cp5bk9wqg0s8y5w3xic1wqzbsjh0wf41-bash-4.4-p19/bin/sh"
/nix/store/arfps9lfd220wmrfsc0bfxnfvwi26a4m-gettext-0.19.8-doc/share/doc/gettext/examples/hello-perl/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cp5bk9wqg0s8y5w3xic1wqzbsjh0wf41-bash-4.4-p19/bin/sh"
/nix/store/arfps9lfd220wmrfsc0bfxnfvwi26a4m-gettext-0.19.8-doc/share/doc/gettext/examples/hello-php/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cp5bk9wqg0s8y5w3xic1wqzbsjh0wf41-bash-4.4-p19/bin/sh"
/nix/store/arfps9lfd220wmrfsc0bfxnfvwi26a4m-gettext-0.19.8-doc/share/doc/gettext/examples/hello-php/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cp5bk9wqg0s8y5w3xic1wqzbsjh0wf41-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/arfps9lfd220wmrfsc0bfxnfvwi26a4m-gettext-0.19.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bd4133nrszq50pd0s5k06ygrcwxla3k7-gettext-0.19.8-info
strip is /nix/store/p8gfvvsf6fc12rzbcmsacgim10nr57di-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bd4133nrszq50pd0s5k06ygrcwxla3k7-gettext-0.19.8-info
checking for references to /build in /nix/store/bd4133nrszq50pd0s5k06ygrcwxla3k7-gettext-0.19.8-info...
```
