From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: init at 1.4.0
Date: Sun, 30 Apr 2017 12:59:07 +0000
Message-ID: <25296.rc114074829@nixpkgs.nixlore.dev>
In-Reply-To: <25296.patch.401ace9cd32d@nixpkgs.nixlore.dev>
References: <25296@nixpkgs.nixlore.dev> <25296.patch.401ace9cd32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25296#discussion_r114074829
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9140,6 +9140,27 @@ in {
>      };
>    };
>  
> +  td_watson = buildPythonApplication rec {

`python-packages.nix` is for Python libraries and not for applications that happen to be written in Python. Please move it elsewhere in the Nixpkgs tree.
