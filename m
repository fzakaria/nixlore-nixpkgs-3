From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assaultcube: init at official master branch , rev = "9f537b0876a39d7686e773040469fbb1417de18b"
Date: Mon, 05 Feb 2018 14:43:24 +0000
Message-ID: <34623.c363104398@nixpkgs.nixlore.dev>
In-Reply-To: <34623@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623#issuecomment-363104398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34623&attempt_id=d01fd661-add8-44c2-af12-4cc29b46cafc)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/28vk6nryy60m998l2fk5hkm6p9knlk41-assaultcube-01052017
shrinking /nix/store/28vk6nryy60m998l2fk5hkm6p9knlk41-assaultcube-01052017/bin/ac_server
shrinking /nix/store/28vk6nryy60m998l2fk5hkm6p9knlk41-assaultcube-01052017/bin/ac_client
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/28vk6nryy60m998l2fk5hkm6p9knlk41-assaultcube-01052017/bin
patching script interpreter paths in /nix/store/28vk6nryy60m998l2fk5hkm6p9knlk41-assaultcube-01052017
checking for references to /build in /nix/store/28vk6nryy60m998l2fk5hkm6p9knlk41-assaultcube-01052017...
/nix/store/28vk6nryy60m998l2fk5hkm6p9knlk41-assaultcube-01052017
```
