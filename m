From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin: init at 0.0.6
Date: Wed, 30 Sep 2020 03:10:37 +0000
Message-ID: <83519.rc497217960@nixpkgs.nixlore.dev>
In-Reply-To: <83519.rc494793731@nixpkgs.nixlore.dev>
References: <83519@nixpkgs.nixlore.dev> <83519.rc494793731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83519#discussion_r497217960
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubelogin/default.nix b/pkgs/applications/networking/cluster/kubelogin/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0a7bc6n78qs2kga1mazh8ar4zsfn5c15w895fpvnh964fy1z33pi";
> +  };
> +
> +  goPackagePath = "github.com/Azure/kubelogin";

thanks, will remove
