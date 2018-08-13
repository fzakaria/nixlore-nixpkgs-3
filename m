From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.4 -> 1.7.5
Date: Mon, 13 Aug 2018 22:55:34 +0000
Message-ID: <44736.c412692870@nixpkgs.nixlore.dev>
In-Reply-To: <44736@nixpkgs.nixlore.dev>
References: <44736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44736#issuecomment-412692870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44736&attempt_id=ddb046d8-6d70-41a6-9d1d-0e3b11d48a69)

Attempted: ocamlPackages.ocaml_extlib, virt-top, beluga

Partial log (click to expand)
```
shrinking /nix/store/hz0zd5hy1nahzhwy4jzpjgm80rlwfnms-beluga-20180403/bin/beluga
shrinking /nix/store/hz0zd5hy1nahzhwy4jzpjgm80rlwfnms-beluga-20180403/bin/lex_dump
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hz0zd5hy1nahzhwy4jzpjgm80rlwfnms-beluga-20180403/bin
patching script interpreter paths in /nix/store/hz0zd5hy1nahzhwy4jzpjgm80rlwfnms-beluga-20180403
/nix/store/hz0zd5hy1nahzhwy4jzpjgm80rlwfnms-beluga-20180403/share/beluga/tools/synconv: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hz0zd5hy1nahzhwy4jzpjgm80rlwfnms-beluga-20180403...
/nix/store/kvh9990rn4g9gvv1dm90is5gxa46l01v-ocaml4.06.1-extlib-1.7.5
/nix/store/mfhfc63d2y07cqxhcgg1iy9s1j041xah-virt-top-2017-11-18-unstable
/nix/store/hz0zd5hy1nahzhwy4jzpjgm80rlwfnms-beluga-20180403
```
