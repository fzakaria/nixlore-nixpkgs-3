From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: Add tern
Date: Sat, 04 Feb 2017 07:32:36 +0000
Message-ID: <22418.rc99461750@nixpkgs.nixlore.dev>
In-Reply-To: <22418.patch.30f18b2b3af0@nixpkgs.nixlore.dev>
References: <22418@nixpkgs.nixlore.dev> <22418.patch.30f18b2b3af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22418#discussion_r99461750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
> @@ -17573,6 +17555,42 @@ let
> [...]
> +      packageName = "resolve-from";
> +      version = "2.0.0";
> +      src = fetchurl {
> +        url = "https://registry.npmjs.org/resolve-from/-/resolve-from-2.0.0.tgz";
> +        sha1 = "9480ab20e94ffa1d9e80a804c7ea147611966b57";
> +      };
> +    };
> +    "tapable-0.2.6" = {

In my case it complained, that tapable in this version was already defined in this file.
