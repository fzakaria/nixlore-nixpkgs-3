From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libraw: 0.18.7 -> 0.18.11 [18.03]
Date: Sat, 12 May 2018 14:36:03 +0000
Message-ID: <40402.c388559349@nixpkgs.nixlore.dev>
In-Reply-To: <40402@nixpkgs.nixlore.dev>
References: <40402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40402#issuecomment-388559349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40402&attempt_id=9d8aff43-34a1-425c-ba05-c0e25f519537)

Attempted: libraw, krita, shotwell, gthumb, nomacs

Partial log (click to expand)
```
shrinking /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/lib/gthumb/extensions/libdesktop_background.so
shrinking /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/lib/gthumb/extensions/libfile_tools.so
shrinking /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/lib/gthumb/extensions/libfind_duplicates.so
shrinking /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/lib/gthumb/extensions/libred_eye_removal.so
shrinking /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/bin/.gthumb-wrapped
gzipping man pages under /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/lib  /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0/bin
patching script interpreter paths in /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0
checking for references to /build in /nix/store/8d6hyw7ci76z0cch3a55hhzvccj6g838-gthumb-3.6.0...
```
