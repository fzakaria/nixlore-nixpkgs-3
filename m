From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit popup appears after adjusting brightness in xfce
Date: Wed, 28 Jan 2026 15:05:58 +0000
Message-ID: <77485.c3811821079@nixpkgs.nixlore.dev>
In-Reply-To: <77485@nixpkgs.nixlore.dev>
References: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485#issuecomment-3811821079
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have `powerManagement.enable`?
> 
> [nixpkgs/nixos/modules/config/power-management.nix](https://github.com/NixOS/nixpkgs/blob/a635b5ee0773f24d5ff98157339b9560d4d07ef7/nixos/modules/config/power-management.nix#L18)
> 
> Line 18 in [a635b5e](/NixOS/nixpkgs/commit/a635b5ee0773f24d5ff98157339b9560d4d07ef7)
>  default = true;

Yes, I didn't change default settings. After I added `powerManagement.enable = false` popup is gone but of course there is no xfce-power-manager running now, so this isn't a proper fix.
