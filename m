From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convox: init at 20171002150509
Date: Fri, 13 Oct 2017 01:45:42 +0000
Message-ID: <30377.rc144450009@nixpkgs.nixlore.dev>
In-Reply-To: <30377.rc144448346@nixpkgs.nixlore.dev>
References: <30377@nixpkgs.nixlore.dev> <30377.rc144448346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30377#discussion_r144450009
X-GitHub-Login: shosti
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

What’s the right way to set that? Should I add myself as a maintainer?
