From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperv-daemons cannot find ip, awk, hv_get_dns_info, or hv_get_dhcp_info
Date: Tue, 23 Oct 2018 11:57:52 +0000
Message-ID: <48621.c432216899@nixpkgs.nixlore.dev>
In-Reply-To: <48621@nixpkgs.nixlore.dev>
References: <48621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48621#issuecomment-432216899
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have a `virtualisation.hypervGuest.enable = true;` that `nixos-install` placed into `hardware-configuration.nix`.
