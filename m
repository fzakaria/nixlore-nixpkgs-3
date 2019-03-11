From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websocat: init at 1.3.0
Date: Mon, 11 Mar 2019 14:56:20 +0000
Message-ID: <57211.rc264271692@nixpkgs.nixlore.dev>
In-Reply-To: <57211.rc264054931@nixpkgs.nixlore.dev>
References: <57211@nixpkgs.nixlore.dev> <57211.rc264054931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57211#discussion_r264271692
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/websocat/default.nix b/pkgs/tools/misc/websocat/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "websocat-${version}";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "vi";
> +    repo   = "websocat";
> +    rev    = "refs/tags/v${version}";

No, you're right and I'm wrong. Thanks. :)
