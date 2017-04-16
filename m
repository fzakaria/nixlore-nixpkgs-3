From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmlmin: init at 0.1.10
Date: Sun, 16 Apr 2017 08:50:36 +0000
Message-ID: <24945.rc111680816@nixpkgs.nixlore.dev>
In-Reply-To: <24945.rc111680627@nixpkgs.nixlore.dev>
References: <24945@nixpkgs.nixlore.dev> <24945.rc111680627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24945#discussion_r111680816
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7748,6 +7748,26 @@ in {
>      };
>    });
>  
> +
> +  htmlmin = buildPythonPackage rec {

Just curious, is there some criterion for which packages go where?  Or are they all being gradually migrated to python-modules?
