From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:19:41 +0000
Message-ID: <553364.rc5119698291@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585776220@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585776220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119698291
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102001941.IKe3lzBMO5VGT5nMDjuG422SzTc4w9wI0Qa_gzNYavQ@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          type = "object";
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;
> +              type = "boolean";
> +              x-declarations = [ ];

documented each annotation and its use-case in ae62d81c218e2c5aa4515e3af6bfdca86abac90f, deferring an omit toggle to a follow-up
