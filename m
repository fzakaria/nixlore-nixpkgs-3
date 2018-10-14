From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adoptopenjdk-bin: init at 11
Date: Sun, 14 Oct 2018 05:41:07 +0000
Message-ID: <48322.rc224980226@nixpkgs.nixlore.dev>
In-Reply-To: <48322.patch.5a50b1f6de0e@nixpkgs.nixlore.dev>
References: <48322@nixpkgs.nixlore.dev> <48322.patch.5a50b1f6de0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48322#discussion_r224980226
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -309,6 +309,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      fullName = "GNU General Public License v2.0 only";
>    };
>  
> +  gpl2Classpath = {
> +    spdxId = "GPL-2.0 WITH Classpath-exception-2.0";

Identifier should be GPL-2.0-with-classpath-exception
