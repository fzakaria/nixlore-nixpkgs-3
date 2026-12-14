From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Mon, 14 Dec 2026 20:34:33 +0000
Message-ID: <560364.rc4919818876@nixpkgs.nixlore.dev>
In-Reply-To: <560364.rc4917209342@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev> <560364.rc4917209342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#discussion_r4919818876
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Updated
