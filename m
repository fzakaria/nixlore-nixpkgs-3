From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: init module
Date: Sat, 08 Oct 2016 17:34:56 +0000
Message-ID: <19363.rc82506565@nixpkgs.nixlore.dev>
In-Reply-To: <19363@nixpkgs.nixlore.dev>
References: <19363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19363#discussion_r82506565
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, git, bash, openssh, pam
> +, sqliteSupport ? true
> +#, pamSupport ? false
> +}:
> +
> +buildGoPackage rec {
> +  name = "gogs-${version}";
> +  version = "v0.9.97";

please remove the v from version
