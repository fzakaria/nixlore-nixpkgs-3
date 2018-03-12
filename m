From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgroove: fix build
Date: Mon, 12 Mar 2018 19:18:38 +0000
Message-ID: <36626.c372431428@nixpkgs.nixlore.dev>
In-Reply-To: <36626@nixpkgs.nixlore.dev>
References: <36626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36626#issuecomment-372431428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36626&attempt_id=293fa986-3fba-429d-9f4b-d1605ace0023)

Attempted: libgroove

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0
shrinking /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0/lib/libgroovefingerprinter.so.4.3.0
shrinking /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0/lib/libgrooveloudness.so.4.3.0
shrinking /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0/lib/libgrooveplayer.so.4.3.0
shrinking /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0/lib/libgroove.so.4.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0/lib
patching script interpreter paths in /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0
checking for references to /build in /nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0...
/nix/store/9b4myv16xfwfhp3hqff7fsyb7mswpana-libgroove-4.3.0
```
