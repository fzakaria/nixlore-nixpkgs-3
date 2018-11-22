From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Thu, 22 Nov 2018 10:11:06 +0000
Message-ID: <50911.rc235667436@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r235667436
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    description = "Skype for business";
> +    longDescription = ''
> +      Lync & Skype for business on linux
> +    '';
> +    homepage = https://tel.red/;
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.Scriptkiddi ];
> +    platforms = platforms.linux;

Maybe `intersectLists platforms.linux platforms.x86_64`?
