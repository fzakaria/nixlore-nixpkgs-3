From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.buildTools: 26.0.1 -> 26.0.2
Date: Wed, 21 Mar 2018 00:48:30 +0000
Message-ID: <36911.c374805557@nixpkgs.nixlore.dev>
In-Reply-To: <36911@nixpkgs.nixlore.dev>
References: <36911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36911#issuecomment-374805557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36911&attempt_id=8eac8962-b805-4536-be50-6285560b894d)

Attempted: androidenv.buildTools

Partial log (click to expand)
```
  inflating: android-8.1.0/split-select
  inflating: android-8.1.0/apksigner
 extracting: android-8.1.0/runtime.properties
  inflating: android-8.1.0/arm-linux-androideabi-ld
  inflating: android-8.1.0/aapt2
patching script interpreter paths in .
./mainDexClasses: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
./apksigner: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
./dx: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/mxifp8narqipg5ldgbshv4j5f2ibmba8-android-build-tools-r26.0.2
```
