From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 13:49:35 +0000
Message-ID: <553364.rc5116862930@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580522252@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580522252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5116862930
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101134935.RKA0UCeuW-m0sa99r0CI2BJUkobbslv-gmiUxTzrVmQ@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +  */
> +  optionToDoc' =
> +    {
> +      mode ? "input",
> +    }:
> +    assert elem mode [
> +      "input"
> +      "output"

thanks for updating the PR description, let's mark this thread as resolved then
