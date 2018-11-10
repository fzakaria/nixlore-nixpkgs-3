From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 2.8.7 -> 2.8.8
Date: Sat, 10 Nov 2018 06:21:20 +0000
Message-ID: <50126.c437562008@nixpkgs.nixlore.dev>
In-Reply-To: <50126@nixpkgs.nixlore.dev>
References: <50126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50126#issuecomment-437562008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50126&attempt_id=a085cbf3-816c-4773-9b4a-f733cf825652)

Attempted: gdcm

Partial log (click to expand)
```
shrinking /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/lib/libgdcmcharls.so.1.1
shrinking /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/lib/libgdcmopenjp2.so.2.1.1
shrinking /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/lib/libgdcmexpat.so.2.0.0
shrinking /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/lib/libgdcmjpeg16.so.2.8.8
shrinking /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/lib/libgdcmjpeg12.so.2.8.8
shrinking /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/lib/libgdcmjpeg8.so.2.8.8
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/lib  /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8/bin
patching script interpreter paths in /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8
checking for references to /build in /nix/store/lij6fjrlr6gy5ipdj3a4g023j4w8k229-gdcm-2.8.8...
```
