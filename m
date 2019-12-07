From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 07 Dec 2019 16:55:41 +0000
Message-ID: <75138.rc355131963@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355131963
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xapp/default.nix b/pkgs/development/python-modules/xapp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pygobject3
> +, gtk3
> +, gobject-introspection
> +, cinnamon
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-xapp";

`python-` prefix is already included by the `buildPythonPackage`.
