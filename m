From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Sun, 27 Jan 2019 14:40:47 +0000
Message-ID: <44086.rc251239787@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc251034140@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc251034140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251239787
X-GitHub-Login: erikarvstedt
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

Fixed: 
https://github.com/NixOS/nixpkgs/pull/44086/commits/70d07bb90e39f7ff32c7c56db08642a89bc17c17
