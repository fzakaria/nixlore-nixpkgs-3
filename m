From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: init at 0.4
Date: Fri, 24 Jan 2020 03:53:12 +0000
Message-ID: <78226.rc370464508@nixpkgs.nixlore.dev>
In-Reply-To: <78226.patch.acc89e85818e@nixpkgs.nixlore.dev>
References: <78226@nixpkgs.nixlore.dev> <78226.patch.acc89e85818e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78226#discussion_r370464508
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  meta = with lib; {
> +    description = "An end-to-end encryption aware Matrix reverse proxy daemon.";
> +    homepage = https://github.com/matrix-org/pantalaimon;

oops, keep forgetting to check for this

```suggestion
    homepage = "https://github.com/matrix-org/pantalaimon";
```
