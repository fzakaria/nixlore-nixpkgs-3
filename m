From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 08 Jun 2020 20:28:27 +0000
Message-ID: <79842.rc436980569@nixpkgs.nixlore.dev>
In-Reply-To: <79842@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r436980569
X-GitHub-Login: doronbehar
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

```suggestion
    url = "https://github.com/liberfa/erfa/blob/master/LICENSE";
```
