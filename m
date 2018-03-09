From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 21:30:36 +0000
Message-ID: <36657.c371950676@nixpkgs.nixlore.dev>
In-Reply-To: <36657@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#issuecomment-371950676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36657&attempt_id=f53e5626-984d-4c77-9411-30ce65c7bda1)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4aqz99q32bvcx1g564n0mpfajcpbvgpg-libpressureaudio-0.1.11.1/lib
patching script interpreter paths in /nix/store/4aqz99q32bvcx1g564n0mpfajcpbvgpg-libpressureaudio-0.1.11.1
checking for references to /build in /nix/store/4aqz99q32bvcx1g564n0mpfajcpbvgpg-libpressureaudio-0.1.11.1...
/nix/store/22pgm6sasamqc8p619gm1n0zn7wav4c7-apulse-0.1.11.1
/nix/store/m25payxhl7rfas62bagmn1b7gir026j2-tor-browser-unwrapped-7.5.2
/nix/store/yabxv1kl4m3zm7h430jqdfsmlwjh7csg-libcardiacarrest-11.0-6
/nix/store/4aqz99q32bvcx1g564n0mpfajcpbvgpg-libpressureaudio-0.1.11.1
/nix/store/h827vsx97r1x5wi260d5va0hqvkd8hxj-pamixer-1.3.1
/nix/store/vzb0krmysiz8jvwlf81vbzsmxv1aa8v3-vpnc-0.5.3-post-r550
```
