From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.8.0 -> 0.9.0
Date: Sat, 21 Jul 2018 20:12:44 +0000
Message-ID: <43917.c406820800@nixpkgs.nixlore.dev>
In-Reply-To: <43917@nixpkgs.nixlore.dev>
References: <43917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43917#issuecomment-406820800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43917&attempt_id=39021d76-7cf9-4d89-bbef-40fe646136e3)

Attempted: proselint

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed proselint-0.9.0
/build/proselint-0.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wwc2vq2d8n4wbfzpsq90man4c7j4n3a6-proselint-0.9.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwc2vq2d8n4wbfzpsq90man4c7j4n3a6-proselint-0.9.0/lib  /nix/store/wwc2vq2d8n4wbfzpsq90man4c7j4n3a6-proselint-0.9.0/bin
patching script interpreter paths in /nix/store/wwc2vq2d8n4wbfzpsq90man4c7j4n3a6-proselint-0.9.0
checking for references to /build in /nix/store/wwc2vq2d8n4wbfzpsq90man4c7j4n3a6-proselint-0.9.0...
wrapping `/nix/store/wwc2vq2d8n4wbfzpsq90man4c7j4n3a6-proselint-0.9.0/bin/proselint'...
```
