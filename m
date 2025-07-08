From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerocool-font: init at 1.0
Date: Tue, 08 Jul 2025 19:02:47 +0000
Message-ID: <416336.rc2193248145@nixpkgs.nixlore.dev>
In-Reply-To: <416336.rc2184168333@nixpkgs.nixlore.dev>
References: <416336@nixpkgs.nixlore.dev> <416336.rc2184168333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416336#discussion_r2193248145
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250708190247.HKxY71Y0-XlRfUQg2GzHWs5RqI1ThQ2ZmQck9QftNXw@z>

> diff --git a/pkgs/by-name/ze/zerocool_ttf/package.nix b/pkgs/by-name/ze/zerocool_ttf/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "zerocool_ttf";

Changed package name to `zerocool_font`
