From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: init at 5.2.1
Date: Mon, 15 Oct 2018 23:12:49 +0000
Message-ID: <48428.rc225345970@nixpkgs.nixlore.dev>
In-Reply-To: <48428.patch.2f6097b783f2@nixpkgs.nixlore.dev>
References: <48428@nixpkgs.nixlore.dev> <48428.patch.2f6097b783f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48428#discussion_r225345970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, cmake, shared ? false }:

We usually prefer shared libraries in nixpkgs.
