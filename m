From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convox: init at 20171002150509
Date: Fri, 13 Oct 2017 02:20:37 +0000
Message-ID: <30377.rc144453134@nixpkgs.nixlore.dev>
In-Reply-To: <30377.rc144448346@nixpkgs.nixlore.dev>
References: <30377@nixpkgs.nixlore.dev> <30377.rc144448346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30377#discussion_r144453134
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convox/default.nix b/pkgs/development/tools/convox/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "20171002150509";
> +
> +  meta = {
> +    homepage = https://convox.com;
> +    description = "Open-source PaaS";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +  };

Yep, just add yourself to [lib/maintainers.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix), and then add a `maintainers = with lib.maintainers; [ shosti ];` entry to `meta`.
