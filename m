From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rio-tiler: 9.4.7 -> 9.6.1
Date: Sun, 27 Dec 2026 19:11:49 +0000
Message-ID: <575738.rc5068004699@nixpkgs.nixlore.dev>
In-Reply-To: <575738.patch.52fb01cb7c01@nixpkgs.nixlore.dev>
References: <575738@nixpkgs.nixlore.dev> <575738.patch.52fb01cb7c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575738#discussion_r5068004699
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isochron/default.nix b/pkgs/development/python-modules/isochron/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [
> +    "isochron"
> +  ];
> +
> +  meta = {
> +    description = "";

Empty description
