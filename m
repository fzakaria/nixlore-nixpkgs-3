From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:19:37 +0000
Message-ID: <553364.rc5119697961@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580602663@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580602663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119697961
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102001937.1pCqR2P7KrIsaNg_X2cgGVDUM3mkb7UshAdosvPBUm4@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +      properties = {
> +        boot = {
> +          type = "object";
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;

Done in 119d6d0d96c2bb36968242a38139a9515bb693be
