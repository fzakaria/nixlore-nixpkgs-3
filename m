From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-platform-tools: 26.0.0 -> 26.0.2
Date: Sun, 03 Dec 2017 22:01:18 +0000
Message-ID: <32289.c348818447@nixpkgs.nixlore.dev>
In-Reply-To: <32289@nixpkgs.nixlore.dev>
References: <32289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32289#issuecomment-348818447
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
λ nixpkgs →  ./result/bin/fastboot --version
fastboot version -4022467
Installed as /nix/store/cb27g8a8s0msgggin7pybpsk43bkl3xv-android-platform-tools-r26.0.2/platform-tools/fastboot
```
Tested that it and adb were able to detect and reboot my phone.


Don't have anything to test Darwin besides:
```
λ nixpkgs →  nix-prefetch-url https://dl.google.com/android/repository/platform-tools_r26.0.2-darwin.zip
path is '/nix/store/gq7dqx1vxx0m04vqqc45j2dsfw92p698-platform-tools_r26.0.2-darwin.zip'
0gy7apw9pmnnm41z6ywglw5va4ghmny4j57778may4q7ar751l56
```
