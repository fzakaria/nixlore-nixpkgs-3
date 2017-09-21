From: "gabesoft" <gabesoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bcolz init at 1.1.2
Date: Thu, 21 Sep 2017 15:02:49 +0000
Message-ID: <29627.rc140268659@nixpkgs.nixlore.dev>
In-Reply-To: <29627.rc140156271@nixpkgs.nixlore.dev>
References: <29627@nixpkgs.nixlore.dev> <29627.rc140156271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29627#discussion_r140268659
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3677,6 +3677,24 @@ in {
>      };
>    };
>  
> +  bcolz = buildPythonPackage rec {

Moved.
