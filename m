From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.buildTools: 26.0.1 -> 26.0.2
Date: Tue, 13 Mar 2018 18:23:39 +0000
Message-ID: <36911.c372769101@nixpkgs.nixlore.dev>
In-Reply-To: <36911@nixpkgs.nixlore.dev>
References: <36911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36911#issuecomment-372769101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36911&attempt_id=a43b540d-2720-4f29-ab90-1a225490e8ea)

Attempted: androidenv.buildTools

Partial log (click to expand)
```
  inflating: android-8.1.0/split-select  
  inflating: android-8.1.0/apksigner  
 extracting: android-8.1.0/runtime.properties  
  inflating: android-8.1.0/arm-linux-androideabi-ld  
  inflating: android-8.1.0/aapt2     
patching script interpreter paths in .
./dx: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
./mainDexClasses: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
./apksigner: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/wlvll606wgaw0sg9vxd9blzcw74nfrp3-android-build-tools-r26.0.2
```
