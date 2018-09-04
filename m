From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radare2: 2.8.0 -> 2.9.0, radare2-cutter: 1.7 -> 1.7.1
Date: Tue, 04 Sep 2018 22:23:06 +0000
Message-ID: <46070.c418537209@nixpkgs.nixlore.dev>
In-Reply-To: <46070@nixpkgs.nixlore.dev>
References: <46070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46070#issuecomment-418537209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46070&attempt_id=068f5ef9-5881-4486-8f1e-7acfc3982b9b)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
shrinking /nix/store/w5dax598lshddybg0h5636gl2vfqh6cz-radare2-cutter-1.7.1/bin/Cutter
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5dax598lshddybg0h5636gl2vfqh6cz-radare2-cutter-1.7.1/bin
patching script interpreter paths in /nix/store/w5dax598lshddybg0h5636gl2vfqh6cz-radare2-cutter-1.7.1
checking for references to /build in /nix/store/w5dax598lshddybg0h5636gl2vfqh6cz-radare2-cutter-1.7.1...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/mzbd90qpjsygbsb080w41zc7j5q7792a-radare2-2.9.0
/nix/store/w5dax598lshddybg0h5636gl2vfqh6cz-radare2-cutter-1.7.1
```
