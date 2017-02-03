From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add vim plugins
Date: Fri, 03 Feb 2017 21:25:09 +0000
Message-ID: <22405.rc99425795@nixpkgs.nixlore.dev>
In-Reply-To: <22405.rc99420497@nixpkgs.nixlore.dev>
References: <22405@nixpkgs.nixlore.dev> <22405.rc99420497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22405#discussion_r99425795
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29806,6 +29806,23 @@ EOF
>      '';
>    };
>  
> +  neovim-remote = buildPythonPackage rec {

You are correct - I'm still getting used to the nixpkgs layout, and naively assumed that python-packages should contain all the packages written in Python.

I'll move it to a more appropriate location.
