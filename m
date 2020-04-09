From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 22:15:14 +0000
Message-ID: <84793.rc406507476@nixpkgs.nixlore.dev>
In-Reply-To: <84793.rc406350498@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.rc406350498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406507476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsenter/default.nix b/pkgs/development/python-modules/nsenter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "nsenter";
> +  version = "0.2";
> +
> +  propagatedBuildInputs = [
> +    contextlib2
> +    argparse

done
