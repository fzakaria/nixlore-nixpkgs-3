From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Mon, 26 Feb 2018 15:22:51 +0000
Message-ID: <35569.rc170626318@nixpkgs.nixlore.dev>
In-Reply-To: <35569.rc170613018@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev> <35569.rc170613018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#discussion_r170626318
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/diceware/default.nix b/pkgs/tools/security/diceware/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, pythonPackages
> +, buildPythonApplication
> +, fetchPypi

And readd `with pythonPackages`?
