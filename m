From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mari0: init at 1.6.2
Date: Thu, 07 May 2020 19:04:34 +0000
Message-ID: <87034.rc421728523@nixpkgs.nixlore.dev>
In-Reply-To: <87034.patch.ed5943c9b103@nixpkgs.nixlore.dev>
References: <87034@nixpkgs.nixlore.dev> <87034.patch.ed5943c9b103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87034#discussion_r421728523
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mari0/default.nix b/pkgs/games/mari0/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    genericName = "mari0";
> +    categories = "Game";
> +  };
> +
> +in
> +
> +stdenv.mkDerivation {
> +  name = "${pname}-${version}";

```suggestion
  inherit pname version;
```
