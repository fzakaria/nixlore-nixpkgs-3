From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymumble: init at 0.3.1
Date: Tue, 24 Mar 2020 08:50:01 +0000
Message-ID: <83237.rc396986773@nixpkgs.nixlore.dev>
In-Reply-To: <83237.rc396849498@nixpkgs.nixlore.dev>
References: <83237@nixpkgs.nixlore.dev> <83237.rc396849498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83237#discussion_r396986773
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  protobuf,
> +  stdenv,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pymumble";
> +  version = "0.3.1";
> +

me neither
