From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelasio: init at unstable-2018-08-13
Date: Thu, 01 Aug 2019 17:35:38 +0000
Message-ID: <63273.rc309815163@nixpkgs.nixlore.dev>
In-Reply-To: <63273.patch.6039ccef9efd@nixpkgs.nixlore.dev>
References: <63273@nixpkgs.nixlore.dev> <63273.patch.6039ccef9efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63273#discussion_r309815163
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gelasio/default.nix b/pkgs/data/fonts/gelasio/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub }:
> +
> +fetchFromGitHub {
> +  pname = "gelasio";

You'll have to revert this to what we had before, since these aren't arguments `fetchFromGitHub` automatically accepts.
