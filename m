From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samsung-unified-linux-driver_1_00_36, tested on nixos x86_64 with m2070w printer/scanner, fixes https://github.com/NixOS/nixpkgs/issues/27995
Date: Mon, 06 Dec 2021 21:11:09 +0000
Message-ID: <57449.c987217383@nixpkgs.nixlore.dev>
In-Reply-To: <57449@nixpkgs.nixlore.dev>
References: <57449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57449#issuecomment-987217383
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tohl I am struggling with this driver.
What is the recommended nixos setting in order to enable it?

i.e. how do I load the module `pkgs/misc/cups/drivers/samsung/1.00.36/module.nix` so that
```nix
services.samsung-unified-linux-driver_1_00_36.enable = true;
```
is actually supported?
