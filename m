From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Fri, 22 Feb 2019 16:32:50 +0000
Message-ID: <55741.rc259415725@nixpkgs.nixlore.dev>
In-Reply-To: <55741.rc259360778@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.rc259360778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r259415725
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ledger-udev-rules/default.nix b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ledger-udev-rules-unstable-${version}";

Got it. There are packages that add `unstable` to their version though, so probably the manual needs to be made clearer/fixed.
