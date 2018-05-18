From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.7 -> 6.4.8
Date: Fri, 18 May 2018 15:33:52 +0000
Message-ID: <40696.c390245438@nixpkgs.nixlore.dev>
In-Reply-To: <40696@nixpkgs.nixlore.dev>
References: <40696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40696#issuecomment-390245438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40696&attempt_id=871fefd7-5ad8-443d-9c7a-d53eaba1f3d8)

Attempted: yarp

Partial log (click to expand)
```
shrinking /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/lib/libYARP_init.so.2.3.70.2
shrinking /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/lib/libYARP_name.so.2.3.70.2
shrinking /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/lib/libYARP_dev.so.2.3.70.2
shrinking /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/lib/libYARP_gsl.so.2.3.70.2
shrinking /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/lib/libYARP_sig.so.2.3.70.2
shrinking /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/lib/libYARP_OS.so.2.3.70.2
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/lib  /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2/bin
patching script interpreter paths in /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2
checking for references to /build in /nix/store/kvbm6mkh9py44l0hjx85b83mrskqf445-yarp-2.3.70.2...
```
