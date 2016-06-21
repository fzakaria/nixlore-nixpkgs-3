From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-openvpn user
Date: Tue, 21 Jun 2016 15:23:46 +0000
Message-ID: <16401.c227475472@nixpkgs.nixlore.dev>
In-Reply-To: <16401@nixpkgs.nixlore.dev>
References: <16401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16401#issuecomment-227475472
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant part of `configuration.nix`

```
  networking.networkmanager.enable = true;
  networking.networkmanager.packages = with pkgs; [
    networkmanager_pptp
    networkmanager_l2tp
    networkmanager_vpnc
    networkmanager_openconnect
  ];
```
