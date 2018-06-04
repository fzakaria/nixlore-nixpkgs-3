From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] docker, dockerTools: Unpin Go 1.9 (remove Go from Docker closure)
Date: Mon, 04 Jun 2018 08:14:05 +0000
Message-ID: <41435.c394271020@nixpkgs.nixlore.dev>
In-Reply-To: <41435@nixpkgs.nixlore.dev>
References: <41435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41435#issuecomment-394271020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41435&attempt_id=cb4c4375-84ec-4930-ae7c-a26e13a5fdd3)

Attempted: tests.docker-tools, tests.docker

Partial log (click to expand)
```
fixing missing hash on '/nix/store/ykdgcy5ssgpv7qfw94jdxip7jpdznh4v-nghttp2-1.32.0-lib'
updating size field on '/nix/store/ykdgcy5ssgpv7qfw94jdxip7jpdznh4v-nghttp2-1.32.0-lib' to 188136
Packing layer...
Computing layer checksum...
builder for '/nix/store/z3vmskdmcq95shpkds54pwckv16hi7m4-docker-layer-nix.drv' failed with exit code 1
cannot build derivation '/nix/store/qgivdlfjad49rhzmafgcswwb5z4m8hah-runtime-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/db46ar5mfh11fi07xaq2zgrdg896i0qq-docker-image-nix.tar.gz.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/va7z1pam988zyi842li11qqif9pll0qy-nixos-test-driver-docker-tools.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8prgrlmb24fi28zhvx5kzzhdw8bwjgwc-vm-test-run-docker-tools.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8prgrlmb24fi28zhvx5kzzhdw8bwjgwc-vm-test-run-docker-tools.drv' failed
```
