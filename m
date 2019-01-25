From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 15:53:42 +0000
Message-ID: <44086.rc251034140@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.5e3e440a60ae@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.5e3e440a60ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251034140
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0xzadin7zvwq7i6ia2l30lsrhyrmwg59az6wcbqy97yfisir08hj";
> +  };
> +
> +  checkInputs = [ click ipython ];
> +
> +  meta = with lib; {
> +    description = "Add .env support to your django/flask apps in development and deployments";
> +    homepage = http://github.com/theskumar/python-dotenv;

```suggestion
    homepage = https://github.com/theskumar/python-dotenv;
```
