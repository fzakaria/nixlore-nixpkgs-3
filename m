From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 20:07:21 +0000
Message-ID: <601349.rc5056911596@nixpkgs.nixlore.dev>
In-Reply-To: <601349.patch.2a0860d88fbc@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.patch.2a0860d88fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5056911596
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225200721.Ep35kfIBnI_DM2EZzeAphjaQ-zSY2qCqAoLEz959f04@z>

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "secretspec"
> +  ];
> +
> +  meta = {
> +    description = "Python bindings for SecretSpec, a declarative secrets manager.";
> +    homepage = "https://github.com/cachix/secretspec";

missing changelog?
