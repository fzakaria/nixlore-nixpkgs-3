From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 4.1.0 -> 4.2.1
Date: Wed, 08 Aug 2018 23:30:03 +0000
Message-ID: <44775.c411586581@nixpkgs.nixlore.dev>
In-Reply-To: <44775@nixpkgs.nixlore.dev>
References: <44775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44775#issuecomment-411586581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44775&attempt_id=4d47de6a-acb9-4ca5-bdaf-4f4c19f0feed)

Attempted: hashcat

Partial log (click to expand)
```
install -m 755 hashcat                                   /nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1
shrinking /nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1/bin/hashcat
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1/bin
patching script interpreter paths in /nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1
/nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1/share/doc/hashcat/extra/tab_completion/install: interpreter directive changed from "/bin/bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1...
/nix/store/wqyvbfx4hazfkb1hqg57ppcnmabkjbf0-hashcat-4.2.1
```
