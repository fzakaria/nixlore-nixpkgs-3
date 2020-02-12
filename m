From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempita: fix broken repo
Date: Wed, 12 Feb 2020 16:34:20 +0000
Message-ID: <79209.rc378368751@nixpkgs.nixlore.dev>
In-Reply-To: <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
References: <79209@nixpkgs.nixlore.dev> <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79209#discussion_r378368751
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
> @@ -1,20 +1,18 @@
> [...]
> +    sha256 = "0nxnkxjvfyxygmws2zxql590mwqsqd1rnhy80m9nbpdh81p7vh9y";
>    };
>  
>    buildInputs = [ nose ];
>  
>    meta = {
> -    homepage = https://github.com/gjhiggins/tempita;
> +    homepage = http://pythonpaste.org/tempita/;

```suggestion
    homepage = "http://pythonpaste.org/tempita/";
```
