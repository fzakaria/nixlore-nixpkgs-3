From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 10:01:42 +0000
Message-ID: <49429.c435329314@nixpkgs.nixlore.dev>
In-Reply-To: <49429@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#issuecomment-435329314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49429&attempt_id=2f502789-d4a8-489f-887a-53f1cb8a633b)

Attempted: protozero, libosmium, osmium-tool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/22vx0b45w2305dkqdqy4hb2yyki1jrnk-osmium-tool-1.9.1
shrinking /nix/store/22vx0b45w2305dkqdqy4hb2yyki1jrnk-osmium-tool-1.9.1/bin/osmium
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/22vx0b45w2305dkqdqy4hb2yyki1jrnk-osmium-tool-1.9.1/bin
patching script interpreter paths in /nix/store/22vx0b45w2305dkqdqy4hb2yyki1jrnk-osmium-tool-1.9.1
checking for references to /build in /nix/store/22vx0b45w2305dkqdqy4hb2yyki1jrnk-osmium-tool-1.9.1...
/nix/store/5ck7jz44npzbbr8fgncd85mbfyk3d6kd-protozero-1.6.3
/nix/store/dqv40d7yz4h8mi4j0xjas6021sb627q2-libosmium-2.14.2
/nix/store/22vx0b45w2305dkqdqy4hb2yyki1jrnk-osmium-tool-1.9.1
```
