From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 14:59:58 +0000
Message-ID: <553364.rc5117183613@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584605179@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584605179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5117183613
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101145958.vj2dDNZAw4EeR3m78N9flf6LItUHl1G5ZqiHGyH8aag@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;
> +              type = "boolean";
> +              x-declarations = [ ];
> +              x-defaultText = { _type = "literalExpression"; text = "false"; };

ok thanks - let's mark this thread resolved.
