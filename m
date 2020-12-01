From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Tue, 01 Dec 2020 07:53:40 +0000
Message-ID: <84939.rc533133356@nixpkgs.nixlore.dev>
In-Reply-To: <84939.patch.5d7ef923cb10@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev> <84939.patch.5d7ef923cb10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#discussion_r533133356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sane/default.nix b/pkgs/development/python-modules/sane/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "python-sane";
> +    sha256 = "0sri01h9sld6w7vgfhwp29n5w19g6idz01ba2giwnkd99k1y2iqg";
> +  };
> +
> +  doCheck = true;

This should be on by default for Python packages.
