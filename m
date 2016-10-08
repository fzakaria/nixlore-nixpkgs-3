From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Sat, 08 Oct 2016 17:28:30 +0000
Message-ID: <19361.rc82506478@nixpkgs.nixlore.dev>
In-Reply-To: <19361.patch.3a1da126a172@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev> <19361.patch.3a1da126a172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#discussion_r82506478
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +buildGoPackage rec {
> +  name = "gogs-${version}";
> +  version = "v0.9.97";
> +
> +  src = fetchFromGitHub {
> +    owner = "gogits";
> +    repo = "gogs";
> +    rev = "${version}";

You could use `rev = "v${version}";` :wink:
