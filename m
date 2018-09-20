From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9.0 -> 1.10.1
Date: Thu, 20 Sep 2018 18:14:44 +0000
Message-ID: <47025.c423281985@nixpkgs.nixlore.dev>
In-Reply-To: <47025@nixpkgs.nixlore.dev>
References: <47025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47025#issuecomment-423281985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47025&attempt_id=a30d4ac2-2816-4913-9114-453b899a0a9e)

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
mkdir: created directory '/nix/store/l0g51gi1wj14dpdi4507ma31k8i233ww-libtensorflow-1.10.1'
/nix/store/l0g51gi1wj14dpdi4507ma31k8i233ww-libtensorflow-1.10.1
```
