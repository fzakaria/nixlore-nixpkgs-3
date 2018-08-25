From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Sat, 25 Aug 2018 10:34:15 +0000
Message-ID: <45564.c415959900@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415959900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=9beabd42-ce16-4169-ae84-0c99a01dd8a8)

Attempted: libtensorflow

Partial log (click to expand)
```
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 326: pkgHostHookVars: readonly variable
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 327: pkgTargetHookVars: readonly variable
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 329: pkgHookVarVars: readonly variable
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 345: propagatedBuildDepFiles: readonly variable
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 346: propagatedHostDepFiles: readonly variable
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 347: propagatedTargetDepFiles: readonly variable
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 348: propagatedDepFilesVars: readonly variable
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 351: allPlatOffsets: readonly variable
mkdir: created directory '/nix/store/fzbg9md3i3zlnsaxv0slrdfy7yr4p6hv-libtensorflow-1.10.0'
/nix/store/fzbg9md3i3zlnsaxv0slrdfy7yr4p6hv-libtensorflow-1.10.0
```
