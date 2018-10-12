From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Fri, 12 Oct 2018 11:59:22 +0000
Message-ID: <48021.c429301944@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-429301944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=d9e5796f-b7b7-4b10-ac8b-295bd1ba38eb)

Attempted: uhub

Partial log (click to expand)
```
shrinking /nix/store/nn8mjdmc3xyvwq7hw1qqs91p7yz8na7h-uhub-0.5.0-mod_topic/mod_topic.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nn8mjdmc3xyvwq7hw1qqs91p7yz8na7h-uhub-0.5.0-mod_topic
checking for references to /build in /nix/store/nn8mjdmc3xyvwq7hw1qqs91p7yz8na7h-uhub-0.5.0-mod_topic...
shrinking RPATHs of ELF executables and libraries in /nix/store/866zhxlpkx6gbarknlxa8ci8b9i16gy5-uhub-0.5.0-mod_no_guest_downloads
shrinking /nix/store/866zhxlpkx6gbarknlxa8ci8b9i16gy5-uhub-0.5.0-mod_no_guest_downloads/mod_no_guest_downloads.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/866zhxlpkx6gbarknlxa8ci8b9i16gy5-uhub-0.5.0-mod_no_guest_downloads
checking for references to /build in /nix/store/866zhxlpkx6gbarknlxa8ci8b9i16gy5-uhub-0.5.0-mod_no_guest_downloads...
/nix/store/5zxd31rx0rv6rnx3bhdm0zdcrh56a01b-uhub-0.5.0
```
