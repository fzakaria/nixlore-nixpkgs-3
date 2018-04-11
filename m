From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apktool: 2.3.1 -> 2.3.2
Date: Wed, 11 Apr 2018 18:35:40 +0000
Message-ID: <38771.c380553173@nixpkgs.nixlore.dev>
In-Reply-To: <38771@nixpkgs.nixlore.dev>
References: <38771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38771#issuecomment-380553173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38771&attempt_id=83d54f2a-c1a4-4eef-887b-9481a79cc458)

Attempted: apktool

Partial log (click to expand)
```
  inflating: android-8.0.0/split-select
  inflating: android-8.0.0/x86_64-linux-android-ld
  inflating: android-8.0.0/zipalign
patching script interpreter paths in .
./26.0.1/apksigner: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
./26.0.1/dx: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
./26.0.1/mainDexClasses: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
building '/nix/store/7s60vqgsp17kclbb9169sv3vj2j9k8a0-apktool-2.3.2.drv'...
installing
/nix/store/5hpzi87kpdib4b9h9physhgpxfyqcfsz-apktool-2.3.2
```
