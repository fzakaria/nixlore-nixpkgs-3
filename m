From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.streamz: fix checks failures
Date: Tue, 07 May 2019 20:37:14 +0000
Message-ID: <61099.rc281819748@nixpkgs.nixlore.dev>
In-Reply-To: <61099.rc281794053@nixpkgs.nixlore.dev>
References: <61099@nixpkgs.nixlore.dev> <61099.rc281794053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61099#discussion_r281819748
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
> @@ -21,6 +21,10 @@ buildPythonPackage rec {
>      sha256 = "cfdd42aa62df299f550768de5002ec83112136a34b44441db9d633b2df802fb4";
>    };
>  
> +  postPatch = ''

Indeed.
Done
