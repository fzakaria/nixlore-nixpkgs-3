From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add vim plugins
Date: Fri, 03 Feb 2017 22:01:52 +0000
Message-ID: <22405.rc99431743@nixpkgs.nixlore.dev>
In-Reply-To: <22405.rc99420497@nixpkgs.nixlore.dev>
References: <22405@nixpkgs.nixlore.dev> <22405.rc99420497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22405#discussion_r99431743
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

Moved in #22417.  Thanks for the feedback.
