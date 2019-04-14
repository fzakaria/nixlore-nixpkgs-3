From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eggnog-mapper: init at 1.0.3
Date: Sun, 14 Apr 2019 23:26:49 +0000
Message-ID: <58905.rc275179294@nixpkgs.nixlore.dev>
In-Reply-To: <58905.patch.77f7ff824d08@nixpkgs.nixlore.dev>
References: <58905@nixpkgs.nixlore.dev> <58905.patch.77f7ff824d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58905#discussion_r275179294
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/eggnog-mapper/default.nix b/pkgs/applications/science/biology/eggnog-mapper/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +
> +
> +  patches = (fetchpatch {
> +    url = https://github.com/eggnogdb/eggnog-mapper/pull/125/commits/b7828e4c8c1c453e391aef050f06ff3f84ff9faf.patch;
> +    sha256 = "0nz1a7ybm4j5c7vdm3annnxz9036iam2044hia341a0am9wydmzk";
> +  });
> +  buildInputs = [ makeWrapper ];

```suggestion

  buildInputs = [ makeWrapper ];
```
