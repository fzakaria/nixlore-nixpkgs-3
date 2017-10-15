From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Pipenv, update pew
Date: Sun, 15 Oct 2017 16:30:39 +0000
Message-ID: <30442.rc144724415@nixpkgs.nixlore.dev>
In-Reply-To: <30442.patch.4192053600d4@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev> <30442.patch.4192053600d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442#discussion_r144724415
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15567,6 +15578,27 @@ in {
>      };
>    };
>  
> +  pipenv = buildPythonPackage rec {

Please move this expression to `python-modules` as described in the header of this file.
