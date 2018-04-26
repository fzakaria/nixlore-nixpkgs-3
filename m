From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tini: 0.17.0 -> 0.18.0
Date: Thu, 26 Apr 2018 04:57:27 +0000
Message-ID: <39521.c384513095@nixpkgs.nixlore.dev>
In-Reply-To: <39521@nixpkgs.nixlore.dev>
References: <39521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39521#issuecomment-384513095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39521&attempt_id=75200cc7-0e47-46f2-a2c4-757c004cb875)

Attempted: tini

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/m85nf5b63v8c82qfbkli0fllvkmag59f-tini-0.18.0/bin/tini
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m85nf5b63v8c82qfbkli0fllvkmag59f-tini-0.18.0
shrinking /nix/store/m85nf5b63v8c82qfbkli0fllvkmag59f-tini-0.18.0/bin/tini
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m85nf5b63v8c82qfbkli0fllvkmag59f-tini-0.18.0/bin
patching script interpreter paths in /nix/store/m85nf5b63v8c82qfbkli0fllvkmag59f-tini-0.18.0
checking for references to /build in /nix/store/m85nf5b63v8c82qfbkli0fllvkmag59f-tini-0.18.0...
/nix/store/m85nf5b63v8c82qfbkli0fllvkmag59f-tini-0.18.0
```
