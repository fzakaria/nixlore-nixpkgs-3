From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-toolkit: 3.0.11 -> 3.0.12
Date: Sat, 06 Oct 2018 12:54:38 +0000
Message-ID: <47963.rc223181724@nixpkgs.nixlore.dev>
In-Reply-To: <47963.patch.11bf98f329f2@nixpkgs.nixlore.dev>
References: <47963@nixpkgs.nixlore.dev> <47963.patch.11bf98f329f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47963#discussion_r223181724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12116,12 +12116,12 @@ let
> [...]
> -    name = "Percona-Toolkit-3.0.11";
> +    name = "Percona-Toolkit-3.0.12";
>      src = fetchFromGitHub {
>        owner = "percona";
>        repo = "percona-toolkit";
> -      rev = "6e5c5c5e6db0a32c6951c8f798c4547539cdab87";
> -      sha256 = "18wxvp7psqrx0zdvg47azrals572hv9fx1s3p0q65s87lnk3q63l";
> +      rev = "e3a693afcf30f43bdacd381c9aba191772f62b96";

Why not use the git tag name here?
