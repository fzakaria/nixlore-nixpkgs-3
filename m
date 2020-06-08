From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 08 Jun 2020 21:16:37 +0000
Message-ID: <79842.rc437006123@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc436980569@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc436980569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r437006123
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -266,6 +266,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      free = false;
>    };
>  
> +  erfa = {
> +    fullName = "ERFA License";
> +    url = https://github.com/liberfa/erfa/blob/master/LICENSE;

Context: https://github.com/NixOS/rfcs/pull/45

We should have a linter for this.
