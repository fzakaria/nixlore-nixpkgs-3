From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-series: init at 0.9.1
Date: Sat, 20 May 2017 16:02:41 +0000
Message-ID: <25666.rc117612375@nixpkgs.nixlore.dev>
In-Reply-To: <25666.rc117556127@nixpkgs.nixlore.dev>
References: <25666@nixpkgs.nixlore.dev> <25666.rc117556127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25666#discussion_r117612375
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-series/default.nix b/pkgs/development/tools/git-series/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildRustPackage rec {
> +  version = "0.9.1";
> +  name = "git-series-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "git-series";
> +    repo = "git-series";
> +    rev = "b5fd4aff43137a777f67771be29e7f9020c0d187";

@8573 Thanks for the review. I have made the change in the "rev" attribute.
