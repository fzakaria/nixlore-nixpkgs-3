From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.network.dhcpNetworks: init nixos option
Date: Mon, 28 Oct 2019 11:14:57 +0000
Message-ID: <72044.c546900494@nixpkgs.nixlore.dev>
In-Reply-To: <72044@nixpkgs.nixlore.dev>
References: <72044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72044#issuecomment-546900494
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it is already sort of implemented by the fact that `nixos-generate-config` enables `DHCP` for each interface detected during install.  This feature is in conflict with that.
