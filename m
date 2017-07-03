From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11idle: init at unstable-2017-07-01
Date: Mon, 03 Jul 2017 06:38:42 +0000
Message-ID: <27062.rc125217861@nixpkgs.nixlore.dev>
In-Reply-To: <27062.patch.a40e8f5f3ac8@nixpkgs.nixlore.dev>
References: <27062@nixpkgs.nixlore.dev> <27062.patch.a40e8f5f3ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27062#discussion_r125217861
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, xlibs, fetchgit }:
> +
> +stdenv.mkDerivation { name = "x11idle";

Version number is missing in name attribute.
