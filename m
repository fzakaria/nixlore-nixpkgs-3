From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoci: 0.4.4
Date: Tue, 29 Oct 2019 16:25:40 +0000
Message-ID: <72258.rc340185073@nixpkgs.nixlore.dev>
In-Reply-To: <72258.patch.214354f79354@nixpkgs.nixlore.dev>
References: <72258@nixpkgs.nixlore.dev> <72258.patch.214354f79354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72258#discussion_r340185073
X-GitHub-Login: ghost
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

Missing a `maintainers` attr, `description` should not start with the name of the package.
