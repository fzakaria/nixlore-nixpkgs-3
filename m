From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quassel-webserver: init at 2.1.1
Date: Thu, 20 Oct 2016 09:09:37 +0000
Message-ID: <19704.rc84240774@nixpkgs.nixlore.dev>
In-Reply-To: <19704.patch.81835ae59a5e@nixpkgs.nixlore.dev>
References: <19704@nixpkgs.nixlore.dev> <19704.patch.81835ae59a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19704#discussion_r84240774
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/quassel-webserver.nix b/nixos/modules/services/web-apps/quassel-webserver.nix
> @@ -0,0 +1,91 @@
> [...]
> +        description = "The default quassel core port";
> +      };
> +      initialBacklogLimit = mkOption {
> +        default = 20;
> +        description = "Amount of backlogs to fetch per buffer on connection";
> +      };
> +      backlogLimit = mkOption {
> +        default = 100;

```
type = type.int;
```
