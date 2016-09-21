From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: init at 10.0.0
Date: Wed, 21 Sep 2016 09:20:56 +0000
Message-ID: <18761.rc79791988@nixpkgs.nixlore.dev>
In-Reply-To: <18761.patch.9cab11980b38@nixpkgs.nixlore.dev>
References: <18761@nixpkgs.nixlore.dev> <18761.patch.9cab11980b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18761#discussion_r79791988
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      platforms = with stdenv.lib.platforms; unix;
> +    };
> +
> +  });
> +
> +in {
> +
> +  nextcloud90 = common {

Why we need multiple versions?
