From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-translations: init at 4.4.0
Date: Tue, 21 Jan 2020 00:59:51 +0000
Message-ID: <78119.rc368771239@nixpkgs.nixlore.dev>
In-Reply-To: <78119.patch.1170b0ecb02b@nixpkgs.nixlore.dev>
References: <78119@nixpkgs.nixlore.dev> <78119.patch.1170b0ecb02b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78119#discussion_r368771239
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-translations/default.nix b/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv
> +, fetchFromGitHub
> +, gettext
> +}:

```suggestion
}:

```
