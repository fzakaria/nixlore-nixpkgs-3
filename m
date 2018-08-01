From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon: init at 1.0.7
Date: Wed, 01 Aug 2018 13:43:38 +0000
Message-ID: <44269.c409579240@nixpkgs.nixlore.dev>
In-Reply-To: <44269@nixpkgs.nixlore.dev>
References: <44269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44269#issuecomment-409579240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44269&attempt_id=42829ea4-6a07-4e6a-af47-8dc98b98ec78)

Attempted: photon

Partial log (click to expand)
```
patching sources
configuring
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rbcakz87lxldn5a8blxvhbp2k7fx93xa-photon-1.0.7
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbcakz87lxldn5a8blxvhbp2k7fx93xa-photon-1.0.7/bin
patching script interpreter paths in /nix/store/rbcakz87lxldn5a8blxvhbp2k7fx93xa-photon-1.0.7
checking for references to /build in /nix/store/rbcakz87lxldn5a8blxvhbp2k7fx93xa-photon-1.0.7...
/nix/store/rbcakz87lxldn5a8blxvhbp2k7fx93xa-photon-1.0.7
```
