From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.nipype: fix build
Date: Fri, 30 Mar 2018 15:40:02 +0000
Message-ID: <37952.rc178314042@nixpkgs.nixlore.dev>
In-Reply-To: <37952.patch.ee1896d63dec@nixpkgs.nixlore.dev>
References: <37952@nixpkgs.nixlore.dev> <37952.patch.ee1896d63dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37952#discussion_r178314042
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
> @@ -36,6 +36,8 @@ buildPythonPackage rec {
>      sha256 = "47f62fda3d6b9a37aa407a6b78c80e91240aa71e61191ed00da68b02839fe258";
>    };
>  
> +  patches = [ ./prov-version.patch ];

Please add a comment that links to this issue: https://github.com/nipy/nipype/issues/2240
