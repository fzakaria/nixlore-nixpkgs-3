From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localstack: init at 0.9.6
Date: Mon, 15 Jul 2019 13:53:38 +0000
Message-ID: <64760.rc303446768@nixpkgs.nixlore.dev>
In-Reply-To: <64760.patch.bfa982783c28@nixpkgs.nixlore.dev>
References: <64760@nixpkgs.nixlore.dev> <64760.patch.bfa982783c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64760#discussion_r303446768
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscli/default.nix b/pkgs/development/python-modules/awscli/default.nix
> @@ -0,0 +1,74 @@
> +{ lib
> +, python
> +, groff
> +, less
> +}:
> +
> +let
> +  py = python.override {

No overrides in `python-packages.nix`.
