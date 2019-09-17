From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbec: init at 0.7.5
Date: Tue, 17 Sep 2019 17:22:17 +0000
Message-ID: <68717.rc325290546@nixpkgs.nixlore.dev>
In-Reply-To: <68717.patch.a0f7cd09977a@nixpkgs.nixlore.dev>
References: <68717@nixpkgs.nixlore.dev> <68717.patch.a0f7cd09977a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68717#discussion_r325290546
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/qbec/default.nix b/pkgs/applications/networking/cluster/qbec/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  modSha256 = "0s1brqvzm1ghhqb46aqfj0lpnaq76rav0hwwb82ccw8h7052y4jn";
> +
> +  meta = {
> +    description = "Configure kubernetes objects on multiple clusters using jsonnet https://qbec.io";
> +    homepage = https://github.com/splunk/qbec;
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ groodt ];
> +    platforms = lib.platforms.unix;

```suggestion
```

`buildGoModule` defaults platforms to `go.meta.platforms`.
