From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fail2ban: 0.10.5 -> 0.11.1
Date: Mon, 02 Dec 2019 07:06:17 +0000
Message-ID: <67931.rc352443678@nixpkgs.nixlore.dev>
In-Reply-To: <67931.patch.15b0ae615685@nixpkgs.nixlore.dev>
References: <67931@nixpkgs.nixlore.dev> <67931.patch.15b0ae615685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67931#discussion_r352443678
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, fetchFromGitHub, python, pythonPackages, gamin }:
> -
> -let version = "0.10.4"; in
> +{ stdenv, fetchFromGitHub, python, pythonPackages, gamin

if we're going to do 2 versions, please rename this file to `generic.nix`
