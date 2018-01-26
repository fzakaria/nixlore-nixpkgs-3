From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meme: init at 2017-09-10
Date: Fri, 26 Jan 2018 20:03:51 +0000
Message-ID: <34299.rc164209757@nixpkgs.nixlore.dev>
In-Reply-To: <34299.patch.056e74dd78ba@nixpkgs.nixlore.dev>
References: <34299@nixpkgs.nixlore.dev> <34299.patch.056e74dd78ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34299#discussion_r164209757
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meme/default.nix b/pkgs/applications/graphics/meme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line utility for creating image macro style memes";
> +    homepage = "https://github.com/nomad-software/meme";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.fgaz ];
> +    platforms = platforms.linux;

Upstream says this should work on Mac. Have you tested to see if this builds on mac via Nixpkgs?
