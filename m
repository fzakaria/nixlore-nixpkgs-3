From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sat, 18 Jan 2020 13:20:34 +0000
Message-ID: <75680.rc368226675@nixpkgs.nixlore.dev>
In-Reply-To: <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368226675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      This module contains JavaScript bindings based on gobject-introspection.
> +    '';
> +
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.mkg20001 ];
> +
> +    knownVulnerabilities = [
> +      "The runtime was extracted from Firefox 52, which EOL’d on September 5, 2018."

It should go to the spdermonkey package. Though I am not sure if it will be possible to whitelist it then.
