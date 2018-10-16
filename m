From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: init at 5.2.1
Date: Tue, 16 Oct 2018 06:32:22 +0000
Message-ID: <48428.rc225412014@nixpkgs.nixlore.dev>
In-Reply-To: <48428.rc225345970@nixpkgs.nixlore.dev>
References: <48428@nixpkgs.nixlore.dev> <48428.rc225345970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48428#discussion_r225412014
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, cmake, shared ? false }:

shared was renamed to enableShared and defaults to true.
