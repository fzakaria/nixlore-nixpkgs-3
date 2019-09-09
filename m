From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut init at 1.2.1
Date: Mon, 09 Sep 2019 01:45:35 +0000
Message-ID: <68263.rc322042777@nixpkgs.nixlore.dev>
In-Reply-To: <68263.rc322007140@nixpkgs.nixlore.dev>
References: <68263@nixpkgs.nixlore.dev> <68263.rc322007140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68263#discussion_r322042777
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      longDescription = ''
> +        Reflection-based IoC frameworks load and cache reflection data for 
> +        every single field, method, and constructor in your code, whereas with 
> +        Micronaut, your application startup time and memory consumption are 
> +        not bound to the size of your codebase.
> +      '';
> +      homepage = https://micronaut.io/;
> +      license = licenses.mit;

Sorry about that I must have been looking at a different results dir
