From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: support for adding plugins
Date: Tue, 25 Jun 2019 21:20:51 +0000
Message-ID: <61385.rc297399034@nixpkgs.nixlore.dev>
In-Reply-To: <61385.rc297376595@nixpkgs.nixlore.dev>
References: <61385@nixpkgs.nixlore.dev> <61385.rc297376595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61385#discussion_r297399034
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins.nix b/pkgs/applications/editors/kakoune/plugins.nix
> @@ -0,0 +1,5 @@
> +{ parinfer-rust }:
> +
> +{
> +    inherit parinfer-rust;

Amended the commit and force-pushed for this.  Thank you!
