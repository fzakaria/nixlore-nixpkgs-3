From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matplotlib: 2.2.3 -> 3.0.0
Date: Sat, 03 Nov 2018 14:37:56 +0000
Message-ID: <49686.c435592779@nixpkgs.nixlore.dev>
In-Reply-To: <49686@nixpkgs.nixlore.dev>
References: <49686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49686#issuecomment-435592779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49686&attempt_id=1fbb94ab-9d24-4206-8b99-f262c76f1e51)

Attempted: python36Packages.matplotlib

Partial log (click to expand)
```
shrinking /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/ft2font.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/_path.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/_tri.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/_image.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/ttconv.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0/lib
patching script interpreter paths in /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0
checking for references to /build in /nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0...
/nix/store/vh4wk52lsndmkjs3c88k73zdfi255k42-python3.6-matplotlib-3.0.0
```
