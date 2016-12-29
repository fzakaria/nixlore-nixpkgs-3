From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init at liberty version
Date: Thu, 29 Dec 2016 09:57:37 +0000
Message-ID: <21447.rc94119223@nixpkgs.nixlore.dev>
In-Reply-To: <21447.patch.49efa083c780@nixpkgs.nixlore.dev>
References: <21447@nixpkgs.nixlore.dev> <21447.patch.49efa083c780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21447#discussion_r94119223
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack/glance.nix b/nixos/modules/virtualisation/openstack/glance.nix
> @@ -0,0 +1,249 @@
> [...]
> +        description = ''
> +          Bootstrap the Glance service by creating the service
> +          tenant, an admin account and a public endpoint. This options
> +          provides a ready-to-use glance service. This is only done at
> +          the first Glance execution by the systemd post start.
> +
> +	  The keystone admin account is used to create required
> +	  Keystone resource for the Glance service.

Indentation is off. Also, you need to use `<para>` if you want the paragraph breaks to show up.
