From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Init at 0.7.13
Date: Fri, 26 Jul 2019 23:26:50 +0000
Message-ID: <65432.rc307938177@nixpkgs.nixlore.dev>
In-Reply-To: <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
References: <65432@nixpkgs.nixlore.dev> <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65432#discussion_r307938177
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "k9s";
> +    rev = version;
> +    sha256 = "0wsj6wc2qi5708cg47l2qblq1cg8fcwxdygpkayib9hapx6lc6f8";
> +  };
> +
> +  modSha256 = "1ia9wx6yd9mdr981lcw58xv39iqzz25r03bmn1c6byxmq2xpcjq8";
> +
> +  subPackages = [ "." ];

Is this necessary?
