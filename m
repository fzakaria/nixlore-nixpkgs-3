From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Sat, 07 Apr 2018 15:51:31 +0000
Message-ID: <38533.rc179920177@nixpkgs.nixlore.dev>
In-Reply-To: <38533.patch.20f18c7d16f3@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.patch.20f18c7d16f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179920177
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicati/default.nix b/pkgs/tools/backup/duplicati/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "2.0.3.3";
> +  channel = "beta";
> +  build_date = "2018-04-02";
> +
> +  src = fetchzip {
> +    url = "https://github.com/duplicati/duplicati/releases/download/v${version}-${version}_${channel}_${build_date}/duplicati-${version}_${channel}_${build_date}.zip";
> +    sha256 = "0hwdpsgrvm3gq648mg9g0z0rk49g71dd8r5i1a8w83pwdqv0hn9c";
> +    stripRoot=false;

Nitpick: Spaces around `=`
