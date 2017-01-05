From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable tests for zope.configuration on Python3.6
Date: Thu, 05 Jan 2017 10:03:51 +0000
Message-ID: <21672.rc94741254@nixpkgs.nixlore.dev>
In-Reply-To: <21672.patch.f67a059a9d02@nixpkgs.nixlore.dev>
References: <21672@nixpkgs.nixlore.dev> <21672.patch.f67a059a9d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21672#discussion_r94741254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27230,6 +27230,8 @@ EOF
>        sha256 = "1x9dfqypgympnlm25p9m43xh4qv3p7d75vksv9pzqibrb4cggw5n";
>      };
>  
> +    doCheck = pythonOlder "3.6";

add a comment here explaining why
