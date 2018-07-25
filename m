From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: boost167 compatibility
Date: Wed, 25 Jul 2018 13:22:08 +0000
Message-ID: <43687.c407752180@nixpkgs.nixlore.dev>
In-Reply-To: <43687@nixpkgs.nixlore.dev>
References: <43687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43687#issuecomment-407752180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43687&attempt_id=77d6299e-d636-4586-a214-ef208ff72b6a)

Attempted: pcl

Partial log (click to expand)
```
shrinking /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1/lib/libpcl_outofcore.so.1.8.1
shrinking /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1/lib/libpcl_features.so.1.8.1
shrinking /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1/lib/libpcl_people.so.1.8.1
shrinking /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1/lib/libpcl_kdtree.so.1.8.1
shrinking /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1/lib/libpcl_common.so.1.8.1
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1/lib  /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1/bin
patching script interpreter paths in /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1
checking for references to /build in /nix/store/44djrm4d9bgn38aga5h4p7gfzi8zf5fy-pcl-1.8.1...
postPatchMkspecs
```
