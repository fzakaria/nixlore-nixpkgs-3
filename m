From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: init at 7.1.8.3036
Date: Thu, 10 May 2018 08:09:13 +0000
Message-ID: <40278.rc187266309@nixpkgs.nixlore.dev>
In-Reply-To: <40278.rc187266069@nixpkgs.nixlore.dev>
References: <40278@nixpkgs.nixlore.dev> <40278.rc187266069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40278#discussion_r187266309
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth/default.nix b/pkgs/applications/misc/googleearth/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  dontPatchELF = true;
> +
> +  meta = {
> +    description = "A world sphere viewer";
> +    homepage = http://earth.google.com;
> +    license = stdenv.lib.licenses.unfree;
> +    maintainers = [ stdenv.lib.maintainers.viric ];

Sure, added myself
