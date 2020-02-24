From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.importlib-metadata: 1.3.0 -> 1.5.0
Date: Mon, 24 Feb 2020 00:00:09 +0000
Message-ID: <80893.rc383052677@nixpkgs.nixlore.dev>
In-Reply-To: <80893.rc383033436@nixpkgs.nixlore.dev>
References: <80893@nixpkgs.nixlore.dev> <80893.rc383033436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80893#discussion_r383052677
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -27,6 +27,9 @@ buildPythonPackage rec {
>      ++ lib.optionals (!isPy3k) [ pathlib2 contextlib2 configparser ];
>  
>    checkInputs = [ importlib-resources packaging ];

don't do this, just delete related test
