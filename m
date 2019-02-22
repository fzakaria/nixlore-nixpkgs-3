From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Fri, 22 Feb 2019 15:33:24 +0000
Message-ID: <55741.rc259390721@nixpkgs.nixlore.dev>
In-Reply-To: <55741.rc259360778@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.rc259360778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r259390721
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

> If a package is not a release but a commit from a repository, then the version part of the name must be the **date of that (fetched) commit**. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

From the manual.
