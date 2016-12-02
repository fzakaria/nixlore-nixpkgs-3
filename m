From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Fri, 02 Dec 2016 20:55:36 +0000
Message-ID: <19529.rc90717986@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90368307@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90368307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90717986
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.virtualisation.glance;
> +  commonConf = ''
> +    [database]
> +    connection = mysql://glance:${cfg.dbPassword}@${cfg.dbHost}/glance

@ip1981 Sorry, I don't understand your point. Could you point me a doc or an example related to the pattern you are suggesting?
