From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ezdxf (Python package): init at 0.8.1
Date: Tue, 25 Apr 2017 06:19:00 +0000
Message-ID: <25192.rc113114557@nixpkgs.nixlore.dev>
In-Reply-To: <25192.patch.244b575a1d88@nixpkgs.nixlore.dev>
References: <25192@nixpkgs.nixlore.dev> <25192.patch.244b575a1d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25192#discussion_r113114557
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6990,6 +6990,28 @@ in {
>      };
>    };
>  
> +  ezdxf = buildPythonPackage rec {

please move this to `pkgs/development/python-modules/ezdxf/default.nix`.
