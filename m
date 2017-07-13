From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump slurm, add pyslurm
Date: Thu, 13 Jul 2017 07:14:12 +0000
Message-ID: <27350.rc127143131@nixpkgs.nixlore.dev>
In-Reply-To: <27350.rc127140191@nixpkgs.nixlore.dev>
References: <27350@nixpkgs.nixlore.dev> <27350.rc127140191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27350#discussion_r127143131
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22378,6 +22378,29 @@ in {
>      };
>    };
>  
> +  pyslurm = buildPythonPackage rec {

This is good. Updated!
