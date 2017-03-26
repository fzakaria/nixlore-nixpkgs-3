From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: init at 3.9
Date: Sun, 26 Mar 2017 07:41:49 +0000
Message-ID: <24330.rc108054145@nixpkgs.nixlore.dev>
In-Reply-To: <24330.patch.7c7e94208831@nixpkgs.nixlore.dev>
References: <24330@nixpkgs.nixlore.dev> <24330.patch.7c7e94208831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24330#discussion_r108054145
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31828,6 +31828,28 @@ EOF
>      };
>    };
>  
> +  rss2email = buildPythonPackage rec {

this is an application and not a Python library and thus doesn't belong in `python-packages.nix`.
