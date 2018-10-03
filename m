From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Wed, 03 Oct 2018 17:36:31 +0000
Message-ID: <45285.c426728008@nixpkgs.nixlore.dev>
In-Reply-To: <45285@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#issuecomment-426728008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45285&attempt_id=9fe9cb1b-6062-4550-bec9-fa0bcdcaf0aa)

Attempted: makeself

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c41siiz03raj8m1frql25gq7b8xry4kr-makeself-2.4.0
gzipping man pages under /nix/store/c41siiz03raj8m1frql25gq7b8xry4kr-makeself-2.4.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c41siiz03raj8m1frql25gq7b8xry4kr-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/c41siiz03raj8m1frql25gq7b8xry4kr-makeself-2.4.0
/nix/store/c41siiz03raj8m1frql25gq7b8xry4kr-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c41siiz03raj8m1frql25gq7b8xry4kr-makeself-2.4.0...
/nix/store/c41siiz03raj8m1frql25gq7b8xry4kr-makeself-2.4.0
```
