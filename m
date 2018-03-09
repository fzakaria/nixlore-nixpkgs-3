From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 21:29:50 +0000
Message-ID: <36657.c371950499@nixpkgs.nixlore.dev>
In-Reply-To: <36657@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#issuecomment-371950499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36657&attempt_id=86b6cc4b-fc3a-4710-8157-172fa1cf2623)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3abzqnq2f65vr1pfm2gsjl7k69lwd25-libpressureaudio-0.1.11.1/lib 
patching script interpreter paths in /nix/store/x3abzqnq2f65vr1pfm2gsjl7k69lwd25-libpressureaudio-0.1.11.1
checking for references to /tmp/nix-build-libpressureaudio-0.1.11.1.drv-0 in /nix/store/x3abzqnq2f65vr1pfm2gsjl7k69lwd25-libpressureaudio-0.1.11.1...
/nix/store/5bbka1qvbh97kc4dxhj15nfhjcjv85l0-apulse-0.1.11.1
/nix/store/3pyvmi822abds3fyw6scdzpi655qsp48-tor-browser-unwrapped-7.5.2
/nix/store/lzwsbkfz81zczq3051awaqv5q1kpn06m-libcardiacarrest-11.0-6
/nix/store/x3abzqnq2f65vr1pfm2gsjl7k69lwd25-libpressureaudio-0.1.11.1
/nix/store/y63r20d3f2m0kz3qxirddibrdppnjrvv-pamixer-1.3.1
/nix/store/rs6i7jr8hqyc5g0dk4jp2mhaniyk88iz-vpnc-0.5.3-post-r550
```
