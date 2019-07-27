From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Init at 0.7.13
Date: Sat, 27 Jul 2019 10:04:14 +0000
Message-ID: <65432.rc307960532@nixpkgs.nixlore.dev>
In-Reply-To: <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
References: <65432@nixpkgs.nixlore.dev> <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65432#discussion_r307960532
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0wsj6wc2qi5708cg47l2qblq1cg8fcwxdygpkayib9hapx6lc6f8";
> +  };
> +
> +  modSha256 = "1ia9wx6yd9mdr981lcw58xv39iqzz25r03bmn1c6byxmq2xpcjq8";
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "Kubernetes CLI To Manage Your Clusters In Style!";

 `meta.description`isn't supposed to end in period. So what about that exclamation mark?
