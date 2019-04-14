From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eggnog-mapper: init at 1.0.3
Date: Sun, 14 Apr 2019 23:27:13 +0000
Message-ID: <58905.rc275179314@nixpkgs.nixlore.dev>
In-Reply-To: <58905.patch.77f7ff824d08@nixpkgs.nixlore.dev>
References: <58905@nixpkgs.nixlore.dev> <58905.patch.77f7ff824d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58905#discussion_r275179314
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/eggnog-mapper/default.nix b/pkgs/applications/science/biology/eggnog-mapper/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # make emapper find diamond & hmmer
> +  makeWrapperArgs = [
> +    ''--prefix PATH ':' "${diamond}/bin"''
> +    ''--prefix PATH ':' "${hmmer}/bin"''
> +    ];
> +
> +

```suggestion
```
