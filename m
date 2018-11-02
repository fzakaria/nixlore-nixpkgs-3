From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.3.4.8 -> 0.3.4.9
Date: Fri, 02 Nov 2018 18:59:42 +0000
Message-ID: <49652.c435477028@nixpkgs.nixlore.dev>
In-Reply-To: <49652@nixpkgs.nixlore.dev>
References: <49652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49652#issuecomment-435477028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49652&attempt_id=f985d507-20fb-45ad-80f3-25a3253471c7)

Attempted: tor

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8z0r61hin2c50nfxa0djgc5yrxhsnxm-tor-0.3.4.9/bin
patching script interpreter paths in /nix/store/d8z0r61hin2c50nfxa0djgc5yrxhsnxm-tor-0.3.4.9
/nix/store/d8z0r61hin2c50nfxa0djgc5yrxhsnxm-tor-0.3.4.9/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d8z0r61hin2c50nfxa0djgc5yrxhsnxm-tor-0.3.4.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/1f2pr6c6pjqq1mpanaxw1yi5yhj54fcn-tor-0.3.4.9-geoip
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1f2pr6c6pjqq1mpanaxw1yi5yhj54fcn-tor-0.3.4.9-geoip
checking for references to /build in /nix/store/1f2pr6c6pjqq1mpanaxw1yi5yhj54fcn-tor-0.3.4.9-geoip...
/nix/store/d8z0r61hin2c50nfxa0djgc5yrxhsnxm-tor-0.3.4.9
```
