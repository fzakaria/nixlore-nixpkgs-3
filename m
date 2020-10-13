From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 13 Oct 2020 05:06:09 +0000
Message-ID: <70177.rc503669221@nixpkgs.nixlore.dev>
In-Reply-To: <70177.patch.12d2e28182a3@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.patch.12d2e28182a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r503669221
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -0,0 +1,72 @@
> +{ stdenv
> +, fetchFromGitHub
> +, scfbuild
> +, python3Packages

This argument is not used (`python3Packages`).
