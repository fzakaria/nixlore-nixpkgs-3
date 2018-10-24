From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fiona: 1.7.13 -> 1.8a2
Date: Wed, 24 Oct 2018 15:06:36 +0000
Message-ID: <49021.c432697846@nixpkgs.nixlore.dev>
In-Reply-To: <49021@nixpkgs.nixlore.dev>
References: <49021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49021#issuecomment-432697846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49021&attempt_id=f1b6756c-053d-4630-9332-4d7fe2267f50)

Attempted: python36Packages.fiona

Partial log (click to expand)
```
shrinking /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/_transform.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/_err.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/_geometry.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/schema.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2/lib  /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2/bin
patching script interpreter paths in /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2
checking for references to /build in /nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2...
wrapping `/nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2/bin/fio'...
/nix/store/szas78k22kk54sjly23alcd2lv8sfxay-python3.6-Fiona-1.8a2
```
