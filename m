From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sun, 15 Dec 2019 17:33:30 +0000
Message-ID: <74562.rc357993699@nixpkgs.nixlore.dev>
In-Reply-To: <74562.rc357979602@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.rc357979602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357993699
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, gtk3
> +, gobject-introspection
> +, wrapGAppsHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pick-colour-picker";
> +  version = "1.5.0-3ec940";

There is only one format 😉 [ISO 8601](https://xkcd.com/1179/)
