From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 2.8.5 -> 2.8.6
Date: Fri, 20 Apr 2018 13:56:56 +0000
Message-ID: <39246.c383104222@nixpkgs.nixlore.dev>
In-Reply-To: <39246@nixpkgs.nixlore.dev>
References: <39246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39246#issuecomment-383104222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39246&attempt_id=eb6db60d-bdec-4a60-8403-d59827ce7c62)

Attempted: gdcm

Partial log (click to expand)
```
shrinking /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/lib/libgdcmcharls.so.1.1
shrinking /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/lib/libgdcmopenjp2.so.2.1.1
shrinking /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/lib/libgdcmexpat.so.2.0.0
shrinking /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/lib/libgdcmjpeg16.so.2.8.6
shrinking /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/lib/libgdcmjpeg12.so.2.8.6
shrinking /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/lib/libgdcmjpeg8.so.2.8.6
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/lib  /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6/bin
patching script interpreter paths in /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6
checking for references to /build in /nix/store/lq4bacd2sagqc424y0rvyy138dgjvb0v-gdcm-2.8.6...
```
