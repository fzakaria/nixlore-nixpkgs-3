From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.10.0 -> 0.10.2
Date: Fri, 17 Aug 2018 02:43:38 +0000
Message-ID: <45170.c413741612@nixpkgs.nixlore.dev>
In-Reply-To: <45170@nixpkgs.nixlore.dev>
References: <45170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45170#issuecomment-413741612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45170&attempt_id=c3230cc6-749b-4334-b05f-b0cbb8bd6016)

Attempted: proselint

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed proselint-0.10.2
/build/proselint-0.10.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mc0rwc184jgcj10rn884h6mp422qfm9z-proselint-0.10.2
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mc0rwc184jgcj10rn884h6mp422qfm9z-proselint-0.10.2/lib  /nix/store/mc0rwc184jgcj10rn884h6mp422qfm9z-proselint-0.10.2/bin
patching script interpreter paths in /nix/store/mc0rwc184jgcj10rn884h6mp422qfm9z-proselint-0.10.2
checking for references to /build in /nix/store/mc0rwc184jgcj10rn884h6mp422qfm9z-proselint-0.10.2...
wrapping `/nix/store/mc0rwc184jgcj10rn884h6mp422qfm9z-proselint-0.10.2/bin/proselint'...
```
