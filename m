From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yowsup: init at v2.5.2
Date: Sat, 14 Oct 2017 09:27:53 +0000
Message-ID: <30406.rc144690336@nixpkgs.nixlore.dev>
In-Reply-To: <30406.patch.523c1057e6e1@nixpkgs.nixlore.dev>
References: <30406@nixpkgs.nixlore.dev> <30406.patch.523c1057e6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30406#discussion_r144690336
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -26537,6 +26537,30 @@ EOF
> [...]
> +    name = "${pname}-${version}";
> +    pname = "yowsup";
> +    version = "v2.5.2";
> +
> +    src = pkgs.fetchFromGitHub {
> +      owner = "tgalal";
> +      repo = "yowsup";
> +      rev = "v2.5.2";

Can just be `rev = version;`.
