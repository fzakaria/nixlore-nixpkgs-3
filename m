From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 15:56:46 +0000
Message-ID: <44616.c411107858@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411107858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=df0d9719-5791-4299-aac8-237528d708ab)

Attempted: caffe

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r72a55iw7i9npmzkvhwff7n7kx833yg5-caffe-1.0-bin/bin
patching script interpreter paths in /nix/store/r72a55iw7i9npmzkvhwff7n7kx833yg5-caffe-1.0-bin
checking for references to /build in /nix/store/r72a55iw7i9npmzkvhwff7n7kx833yg5-caffe-1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/rmyyd9pcbchbyd7wi2nwfgmxqmiy1b81-caffe-1.0
shrinking /nix/store/rmyyd9pcbchbyd7wi2nwfgmxqmiy1b81-caffe-1.0/lib/libcaffe.so.1.0.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmyyd9pcbchbyd7wi2nwfgmxqmiy1b81-caffe-1.0/lib
patching script interpreter paths in /nix/store/rmyyd9pcbchbyd7wi2nwfgmxqmiy1b81-caffe-1.0
checking for references to /build in /nix/store/rmyyd9pcbchbyd7wi2nwfgmxqmiy1b81-caffe-1.0...
```
