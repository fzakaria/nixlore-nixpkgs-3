From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 Needed
Date: Fri, 16 Nov 2018 20:19:26 +0000
Message-ID: <49679.c439515179@nixpkgs.nixlore.dev>
In-Reply-To: <49679@nixpkgs.nixlore.dev>
References: <49679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49679#issuecomment-439515179
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same Problem as described in this issue, but simply adding
```
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable_390;
```
to my `configuration.nix ` yields following error:
```
error: The option `hardware.nvidia.package' defined in `/etc/nixos/configuration.nix' does not exist.
```
I need more Information to set this up correctly. Can anybody help me?

**Edit:**

Nevermind. I didn't notice the referenced pull-request still being open.
