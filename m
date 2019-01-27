From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sun, 27 Jan 2019 13:01:23 +0000
Message-ID: <53416.rc251235406@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245868150@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245868150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r251235406
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.env.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.env.nix
> @@ -0,0 +1,149 @@
> [...]
> +# LDAP_START_TLS=False
> +# LDAP_ROOT_DN=dc=domain,dc=com
> +
> +FUNKWHALE_FRONTEND_PATH=/srv/funkwhale/front/dist
> +
> +# Nginx related configuration
> +NGINX_MAX_BODY_SIZE=30M
> +''

thanks. There's only one file now, and such comments are removed
