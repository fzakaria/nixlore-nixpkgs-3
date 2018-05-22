From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] form: init at 4.2.0
Date: Tue, 22 May 2018 16:51:08 +0000
Message-ID: <40693.rc189975450@nixpkgs.nixlore.dev>
In-Reply-To: <40693.patch.5b71c8637094@nixpkgs.nixlore.dev>
References: <40693@nixpkgs.nixlore.dev> <40693.patch.5b71c8637094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40693#discussion_r189975450
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/form/default.nix b/pkgs/applications/science/math/form/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl }:

Did you consider this upstream recommendation?

> Before building FORM, it is advised to install the optional dependencies gmp and zlib for better performance.
