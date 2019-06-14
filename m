From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Fri, 14 Jun 2019 02:47:43 +0000
Message-ID: <63007.rc293643549@nixpkgs.nixlore.dev>
In-Reply-To: <63007.rc293642638@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.rc293642638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293643549
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -0,0 +1,32 @@
> +{ pkgs
> +, lib
> +, pythonPackages

I'm glad you didn't mention it before. I just figured it out independently. I love when there's no magic.
