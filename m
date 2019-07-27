From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-chromecast: init at 0.0.11
Date: Sat, 27 Jul 2019 16:50:26 +0000
Message-ID: <65447.rc307970840@nixpkgs.nixlore.dev>
In-Reply-To: <65447.patch.56bb5fedb250@nixpkgs.nixlore.dev>
References: <65447@nixpkgs.nixlore.dev> <65447.patch.56bb5fedb250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65447#discussion_r307970840
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "vishen";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1p8yilg8iv66g2752ygvy0hzs46d6f92rn7jb7wxz9j216yz4gvj";
> +  };
> +  modSha256 = "01zmhrkgdfkf0ssd7mydf6lhqipwcqbm9bim5sayhms4bzbljaic";

```suggestion

  modSha256 = "01zmhrkgdfkf0ssd7mydf6lhqipwcqbm9bim5sayhms4bzbljaic";
```

nitpick
