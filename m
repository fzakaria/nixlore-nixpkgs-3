From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update pypi2nix
Date: Tue, 29 Oct 2019 22:23:42 +0000
Message-ID: <72052.rc340354424@nixpkgs.nixlore.dev>
In-Reply-To: <72052.rc339771057@nixpkgs.nixlore.dev>
References: <72052@nixpkgs.nixlore.dev> <72052.rc339771057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72052#discussion_r340354424
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsley/default.nix b/pkgs/development/python-modules/parsley/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.3";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0hcd41bl07a8sx7nmx12p16xprnblc4phxkawwmmy78n8y6jfi4l";
> +  };
> +  doCheck = false;
> +  meta = {
> +    license = stdenv.lib.licenses.mit;

fixed
