From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpkali: 0.9 -> 1.1.1
Date: Wed, 28 Feb 2018 17:42:05 +0000
Message-ID: <36047.c369320598@nixpkgs.nixlore.dev>
In-Reply-To: <36047@nixpkgs.nixlore.dev>
References: <36047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36047#issuecomment-369320598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36047&attempt_id=aaa0bc0a-913f-4409-ae7f-66737e60ab5b)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzsixhwn3mbldm78s0702ck4ljsh9sas-tcpkali-1.1.1
shrinking /nix/store/mzsixhwn3mbldm78s0702ck4ljsh9sas-tcpkali-1.1.1/bin/tcpkali
gzipping man pages under /nix/store/mzsixhwn3mbldm78s0702ck4ljsh9sas-tcpkali-1.1.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzsixhwn3mbldm78s0702ck4ljsh9sas-tcpkali-1.1.1/bin
patching script interpreter paths in /nix/store/mzsixhwn3mbldm78s0702ck4ljsh9sas-tcpkali-1.1.1
checking for references to /build in /nix/store/mzsixhwn3mbldm78s0702ck4ljsh9sas-tcpkali-1.1.1...
/nix/store/mzsixhwn3mbldm78s0702ck4ljsh9sas-tcpkali-1.1.1
```
