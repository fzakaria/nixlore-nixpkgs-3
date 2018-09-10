From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] et-book: init at 1.0
Date: Mon, 10 Sep 2018 13:07:31 +0000
Message-ID: <46471.rc216313797@nixpkgs.nixlore.dev>
In-Reply-To: <46471.patch.96b25ee5bd06@nixpkgs.nixlore.dev>
References: <46471@nixpkgs.nixlore.dev> <46471.patch.96b25ee5bd06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46471#discussion_r216313797
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/et-book/default.nix b/pkgs/data/fonts/et-book/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +fetchFromGitHub rec {
> +  rev = "1.0";

Since upstream is not versioned, this should be `2018-09-10`
