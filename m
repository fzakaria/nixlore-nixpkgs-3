From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.94 -> 0.97
Date: Wed, 28 Feb 2018 07:29:29 +0000
Message-ID: <35908.c369146256@nixpkgs.nixlore.dev>
In-Reply-To: <35908@nixpkgs.nixlore.dev>
References: <35908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35908#issuecomment-369146256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35908&attempt_id=a6127a57-a615-4124-8d28-6a2c9d06b943)

Partial log (click to expand)
```
shrinking /nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97/bin/msiinfo
shrinking /nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97/bin/msibuild
shrinking /nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97/lib/libmsi.so.0.0.0
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97/lib  /nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97/bin
patching script interpreter paths in /nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97
/nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97/bin/msidiff: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97/bin/msidump: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97...
/nix/store/drpx5ndr9nhb8fcya8l5qkb7c4b385ri-msitools-0.97
```
