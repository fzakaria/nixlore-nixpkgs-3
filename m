From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI Boot Option fails to start after fresh 19.03 install
Date: Mon, 07 Oct 2019 01:37:13 +0000
Message-ID: <70518.c538811831@nixpkgs.nixlore.dev>
In-Reply-To: <70518@nixpkgs.nixlore.dev>
References: <70518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70518#issuecomment-538811831
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codygman 

I am running Nixos on UEFi with below config

```
   boot = {
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };
      kernelPackages = pkgs.linuxPackages_latest;
    };
```
