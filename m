From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Sun, 09 Oct 2016 10:51:05 +0000
Message-ID: <19361.rc82519993@nixpkgs.nixlore.dev>
In-Reply-To: <19361.rc82506464@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev> <19361.rc82506464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#discussion_r82519993
X-GitHub-Login: schneefux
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

@primeos @groxxda `v` is removed.
