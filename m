From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 07:57:38 +0000
Message-ID: <45340.rc211170562@nixpkgs.nixlore.dev>
In-Reply-To: <45340.patch.ac2684cf77f4@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.patch.ac2684cf77f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r211170562
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
> @@ -47,6 +47,7 @@ in
>      "aarch64-linux" = stagesLinux;
>      "mipsel-linux" = stagesLinux;
>      "powerpc-linux" = /* stagesLinux */ stagesNative;
> +    powerpc64le-linux = stagesLinux;

Use `"` here and other such places for consistency
