From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 18:27:31 +0000
Message-ID: <45058.rc210363643@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.13e2e19158bc@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.13e2e19158bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210363643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
> @@ -0,0 +1,21 @@
> [...]
> +with lib;
> +{
> +  options = {
> +    xdg.autostart.enable = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        Whether to install files to support the XDG Autostart specification.

It would be nice to have a link to the specification `<link xlink:href="https://specifications.freedesktop.org/autostart-spec/autostart-spec-latest.html">XDG Autostart specification</link>`
