From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Mon, 05 Dec 2016 08:30:06 +0000
Message-ID: <20905.rc90819240@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc90788308@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc90788308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90819240
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -629,4 +629,5 @@
>    ./virtualisation/vmware-guest.nix
>    ./virtualisation/xen-dom0.nix
>    ./virtualisation/xe-guest-utilities.nix
> +  ./virtualisation/keystone.nix

My preference is your point 2. Moreover, this is already the openstack nix packages layout.
