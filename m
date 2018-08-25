From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Sat, 25 Aug 2018 10:34:50 +0000
Message-ID: <45564.c415959932@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415959932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=bd03841f-32f0-4559-abf7-aedfb44a28e4)

Attempted: libtensorflow

Partial log (click to expand)
```
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 332: pkgHostHookVars: readonly variable
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 333: pkgTargetHookVars: readonly variable
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 335: pkgHookVarVars: readonly variable
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 351: propagatedBuildDepFiles: readonly variable
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 352: propagatedHostDepFiles: readonly variable
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 353: propagatedTargetDepFiles: readonly variable
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 354: propagatedDepFilesVars: readonly variable
/nix/store/xihd75c11ddpi91qksyjfgpnz7zg3pgx-stdenv-darwin/setup: line 357: allPlatOffsets: readonly variable
mkdir: created directory '/nix/store/aarzswx3zlggmp9cy4jrpz7ijxqy30cd-libtensorflow-1.10.0'
/nix/store/aarzswx3zlggmp9cy4jrpz7ijxqy30cd-libtensorflow-1.10.0
```
