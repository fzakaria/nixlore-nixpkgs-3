From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Sun, 12 Jul 2020 11:40:23 +0000
Message-ID: <66856.c657210287@nixpkgs.nixlore.dev>
In-Reply-To: <66856@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#issuecomment-657210287
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A nixosTests.installer.lvm` currently complains:

```
machine #   WARNING: Device /dev/vda1 not initialized in udev database even after waiting 10000000 microseconds.
machine #   WARNING: Device /dev/vda1 not initialized in udev database even after waiting 10000000 microseconds.
```
