From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: 0.8.5 -> 0.8.6
Date: Thu, 08 Mar 2018 18:06:23 +0000
Message-ID: <36545.c371572322@nixpkgs.nixlore.dev>
In-Reply-To: <36545@nixpkgs.nixlore.dev>
References: <36545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36545#issuecomment-371572322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36545&attempt_id=6c6d412d-04a4-49c6-81d9-6c56ff19f15c)

Partial log (click to expand)
```
Successfully installed gitless-0.8.6
/tmp/nix-build-gitless-0.8.6.drv-0/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/49m7aj5a77km9i0npzs0v4m821nmnhks-gitless-0.8.6
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/49m7aj5a77km9i0npzs0v4m821nmnhks-gitless-0.8.6/lib  /nix/store/49m7aj5a77km9i0npzs0v4m821nmnhks-gitless-0.8.6/bin 
patching script interpreter paths in /nix/store/49m7aj5a77km9i0npzs0v4m821nmnhks-gitless-0.8.6
checking for references to /tmp/nix-build-gitless-0.8.6.drv-0 in /nix/store/49m7aj5a77km9i0npzs0v4m821nmnhks-gitless-0.8.6...
wrapping `/nix/store/49m7aj5a77km9i0npzs0v4m821nmnhks-gitless-0.8.6/bin/gl'...
/nix/store/49m7aj5a77km9i0npzs0v4m821nmnhks-gitless-0.8.6
```
