From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisonpp: init at 1.21-45
Date: Wed, 25 Mar 2020 15:12:34 +0000
Message-ID: <81736.rc397933191@nixpkgs.nixlore.dev>
In-Reply-To: <81736.patch.0fae85298345@nixpkgs.nixlore.dev>
References: <81736@nixpkgs.nixlore.dev> <81736.patch.0fae85298345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81736#discussion_r397933191
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/bisonpp/default.nix b/pkgs/development/tools/parsing/bisonpp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "bisonpp";
> +    rev = version;
> +    sha256 = "0mp6cvbm2rfjwff3n9xz0gfxmdamad55nlr9f5q5dy0h6c43mh8x";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "The original bison++ project, brought up to date with modern compilers";
> +    homepage = https://github.com/jarro2783/bisonpp;

```suggestion
    homepage = "https://github.com/jarro2783/bisonpp";
````
