From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdf-quench: init at 1.0.5
Date: Mon, 23 Apr 2018 18:51:32 +0000
Message-ID: <39379.c383683153@nixpkgs.nixlore.dev>
In-Reply-To: <39379@nixpkgs.nixlore.dev>
References: <39379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39379#issuecomment-383683153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39379&attempt_id=abf1dff6-641b-4fa6-926f-d08fc63e61ce)

Attempted: pdf-quench

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/jb47xxiriik09drlprdpsxvc9dqa2wbg-pdf-quench-1.0.5/bin/pdf-quench
shrinking RPATHs of ELF executables and libraries in /nix/store/jb47xxiriik09drlprdpsxvc9dqa2wbg-pdf-quench-1.0.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jb47xxiriik09drlprdpsxvc9dqa2wbg-pdf-quench-1.0.5/bin
patching script interpreter paths in /nix/store/jb47xxiriik09drlprdpsxvc9dqa2wbg-pdf-quench-1.0.5
checking for references to /build in /nix/store/jb47xxiriik09drlprdpsxvc9dqa2wbg-pdf-quench-1.0.5...
wrapping `/nix/store/jb47xxiriik09drlprdpsxvc9dqa2wbg-pdf-quench-1.0.5/bin/.pdf-quench-wrapped'...
/nix/store/jb47xxiriik09drlprdpsxvc9dqa2wbg-pdf-quench-1.0.5
```
