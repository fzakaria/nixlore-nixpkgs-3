From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut init at 1.2.1
Date: Sun, 08 Sep 2019 12:23:22 +0000
Message-ID: <68263.rc322007140@nixpkgs.nixlore.dev>
In-Reply-To: <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
References: <68263@nixpkgs.nixlore.dev> <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68263#discussion_r322007140
X-GitHub-Login: markuskowa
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

The LICENSE file says apache 2.0 (`asl20`)
