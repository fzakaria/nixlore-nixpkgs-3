From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ezdxf (Python package): init at 0.8.1
Date: Tue, 25 Apr 2017 12:29:17 +0000
Message-ID: <25192.rc113181222@nixpkgs.nixlore.dev>
In-Reply-To: <25192.rc113114557@nixpkgs.nixlore.dev>
References: <25192@nixpkgs.nixlore.dev> <25192.rc113114557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25192#discussion_r113181222
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6990,6 +6990,28 @@ in {
>      };
>    };
>  
> +  ezdxf = buildPythonPackage rec {

Is there a clear criterion for what belongs inline in `python-packages.nix` and what belongs in a separate file? I just looked and guessed.
