From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoci: 0.4.4
Date: Wed, 30 Oct 2019 05:47:58 +0000
Message-ID: <72258.rc340438937@nixpkgs.nixlore.dev>
In-Reply-To: <72258.rc340185073@nixpkgs.nixlore.dev>
References: <72258@nixpkgs.nixlore.dev> <72258.rc340185073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72258#discussion_r340438937
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/umoci/default.nix b/pkgs/applications/virtualization/umoci/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "openSUSE";
> +    repo = "umoci";
> +    rev = "v${version}";
> +    sha256 = "1mmk9y6xk0qk5rgysmm7x16b025zzwa2sd13jd32drd48scai2dw";
> +  };
> +
> +  meta = {

description: it's a recursive acronym. Copy pasted from their github repo
maintainers: done
