From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: Build everywhere, since MinGW works
Date: Fri, 21 Sep 2018 18:45:27 +0000
Message-ID: <47143.c423635368@nixpkgs.nixlore.dev>
In-Reply-To: <47143@nixpkgs.nixlore.dev>
References: <47143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47143#issuecomment-423635368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47143&attempt_id=32fa4717-9466-468d-b74a-7692f27179e5)

Attempted: libusb1

Partial log (click to expand)
```
these paths will be fetched (0.34 MiB download, 1.58 MiB unpacked):
  /nix/store/i2arky2dcp1j06brjgjhchv0vsaz7f8g-systemd-239-lib
  /nix/store/qdabwk0s09lsyc2xx4hva65c0h4qklbq-libusb-1.0.22
copying path '/nix/store/i2arky2dcp1j06brjgjhchv0vsaz7f8g-systemd-239-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/qdabwk0s09lsyc2xx4hva65c0h4qklbq-libusb-1.0.22' from 'https://cache.nixos.org'...
/nix/store/qdabwk0s09lsyc2xx4hva65c0h4qklbq-libusb-1.0.22
```
