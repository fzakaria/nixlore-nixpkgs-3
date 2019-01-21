From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 18:31:58 +0000
Message-ID: <54425.rc249547355@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249547355
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht.nix b/nixos/modules/services/misc/sr-ht.nix
> @@ -0,0 +1,221 @@
> [...]
> +in {
> +  options = {
> +    services.sr-ht = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable the sr-ht service

maybe better 
```
Enable sr.ht - git hosting, continuous integration, mailing list, ticket tracking, task dispatching, wiki and account management services.
```
