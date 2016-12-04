From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxcfs: init at 2.0.4
Date: Sun, 04 Dec 2016 13:10:53 +0000
Message-ID: <20858.rc90777049@nixpkgs.nixlore.dev>
In-Reply-To: <20858.rc90769035@nixpkgs.nixlore.dev>
References: <20858@nixpkgs.nixlore.dev> <20858.rc90769035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20858#discussion_r90777049
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxcfs.nix b/nixos/modules/virtualisation/lxcfs.nix
> @@ -0,0 +1,49 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          This enables LXCFS, a FUSE filesystem for LXC.
> +          To use lxcfs in include the following configuration in your
> +          container configuration:
> +          `
> +            lxc.include = ${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf

That's even better, thanks!
