From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.streamz: fix checks failures
Date: Tue, 07 May 2019 19:24:55 +0000
Message-ID: <61099.rc281794053@nixpkgs.nixlore.dev>
In-Reply-To: <61099.patch.d7095b2bd9b4@nixpkgs.nixlore.dev>
References: <61099@nixpkgs.nixlore.dev> <61099.patch.d7095b2bd9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61099#discussion_r281794053
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
> @@ -21,6 +21,10 @@ buildPythonPackage rec {
>      sha256 = "cfdd42aa62df299f550768de5002ec83112136a34b44441db9d633b2df802fb4";
>    };
>  
> +  postPatch = ''

lgtm, just needs a comment :+1:
