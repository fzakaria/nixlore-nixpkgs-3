From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Mon, 08 Jul 2019 15:41:32 +0000
Message-ID: <51161.rc301165276@nixpkgs.nixlore.dev>
In-Reply-To: <51161.rc301051745@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev> <51161.rc301051745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#discussion_r301165276
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -10,14 +10,14 @@
>  
>  stdenv.mkDerivation rec {
>    name = "palemoon-${version}";

> For convenience, you can also use pname and version attributes and mkDerivation will automatically set name to "${pname}-${version}" by default. Since RFC 0035, this is preferred for packages in Nixpkgs, as it allows us to reuse the version easily
> https://github.com/NixOS/nixpkgs/commit/902952d3a3c1f579a6a68da54c4d1403f30ccfdc
