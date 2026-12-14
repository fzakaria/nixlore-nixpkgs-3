From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Mon, 14 Dec 2026 17:25:36 +0000
Message-ID: <560364.rc4917209342@nixpkgs.nixlore.dev>
In-Reply-To: <560364.patch.f6c8d82b8540@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev> <560364.patch.f6c8d82b8540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#discussion_r4917209342
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214172536.bgQbzInZ5X1yZDTTHvb58MgYShS_3_zDPkg7nSmgiQM@z>

> diff --git a/pkgs/development/python-modules/mcap-protobuf-support/default.nix b/pkgs/development/python-modules/mcap-protobuf-support/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  protobuf,
> +  pytestCheckHook,
> +  setuptools,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "mcap-protobuf-support";
> +  version = "0.5.4";

latest is 0.6.0
