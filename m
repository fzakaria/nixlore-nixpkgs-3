From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sun, 02 Jul 2017 09:41:24 +0000
Message-ID: <27006.rc125178518@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc125154440@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc125154440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125178518
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, callPackage, callPackage_i686, buildEnv
> +, includeGUI ? true

Why bother joining the two tools in a single output?
