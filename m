From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.8.6 -> 0.9.0
Date: Thu, 15 Mar 2018 16:26:41 +0000
Message-ID: <37119.c373437607@nixpkgs.nixlore.dev>
In-Reply-To: <37119@nixpkgs.nixlore.dev>
References: <37119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37119#issuecomment-373437607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37119&attempt_id=6adf5049-5201-4bf0-bade-13b709be95e0)

Attempted: synthv1

Partial log (click to expand)
```
shrinking /nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0/lib/libsynthv1_ui.so.0.9.0
shrinking /nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0/lib/libsynthv1.so.0.9.0
gzipping man pages under /nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0/lib  /nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0/bin
patching script interpreter paths in /nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0
checking for references to /build in /nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/s8mbydk1c06mlfykvyyfh90v068kzsm0-synthv1-0.9.0
```
