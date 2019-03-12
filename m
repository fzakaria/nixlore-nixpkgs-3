From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tamsyn: init at 1.11
Date: Tue, 12 Mar 2019 14:11:11 +0000
Message-ID: <57482.rc264697954@nixpkgs.nixlore.dev>
In-Reply-To: <57482.patch.f61b46553398@nixpkgs.nixlore.dev>
References: <57482@nixpkgs.nixlore.dev> <57482.patch.f61b46553398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57482#discussion_r264697954
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/tamsyn/default.nix b/pkgs/data/fonts/tamsyn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = "13l7ighfmn3kmqmchlksfg8ss22ndjk71rs0f9fn5p5zk7s4dn5x";
> +
> +  meta = with stdenv.lib; {
> +    description = "A monospace bitmap font aimed at programmers";
> +    longDescription = '' Tamsyn is a monospace bitmap font, primarily aimed at

```suggestion
    longDescription = ''Tamsyn is a monospace bitmap font, primarily aimed at
```
