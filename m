From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.buildTools: 26.0.1 -> 26.0.2
Date: Tue, 20 Mar 2018 22:27:17 +0000
Message-ID: <36911.c374778585@nixpkgs.nixlore.dev>
In-Reply-To: <36911@nixpkgs.nixlore.dev>
References: <36911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36911#issuecomment-374778585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36911&attempt_id=037724e7-4d61-4d5a-9ad5-0ab45dfd8419)

Attempted: androidenv.buildTools

Partial log (click to expand)
```
 extracting: android-8.1.0/runtime.properties
  inflating: android-8.1.0/source.properties
  inflating: android-8.1.0/split-select
  inflating: android-8.1.0/x86_64-linux-android-ld
  inflating: android-8.1.0/zipalign
patching script interpreter paths in .
./26.0.2/dx: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
./26.0.2/mainDexClasses: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
./26.0.2/apksigner: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/crp4afd66c5wdi99z81j11kkh2jwlj8k-android-build-tools-r26.0.2
```
