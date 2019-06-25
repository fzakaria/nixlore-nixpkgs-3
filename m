From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: support for adding plugins
Date: Tue, 25 Jun 2019 20:22:58 +0000
Message-ID: <61385.rc297376595@nixpkgs.nixlore.dev>
In-Reply-To: <61385.patch.2a911454d349@nixpkgs.nixlore.dev>
References: <61385@nixpkgs.nixlore.dev> <61385.patch.2a911454d349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61385#discussion_r297376595
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins.nix b/pkgs/applications/editors/kakoune/plugins.nix
> @@ -0,0 +1,5 @@
> +{ parinfer-rust }:
> +
> +{
> +    inherit parinfer-rust;

```suggestion
  inherit parinfer-rust;
```
