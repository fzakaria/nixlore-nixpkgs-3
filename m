From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 22:53:36 +0000
Message-ID: <553364.rc5119350611@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580423314@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580423314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119350611
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101225336.2os8DxfgMh0Zpcs5bv7tBqdUmYM1p51A0_MtNHePZLA@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +    ```
> +  */
> +  optionToDoc' =
> +    {
> +      mode ? "input",
> +    }:
> +    assert elem mode [
> +      "input"

I'm keeping this one unresolved just to keep that in mind
