From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manylinux packages for Python
Date: Thu, 21 Nov 2019 17:52:31 +0000
Message-ID: <73866.rc349232033@nixpkgs.nixlore.dev>
In-Reply-To: <73866.rc349223110@nixpkgs.nixlore.dev>
References: <73866@nixpkgs.nixlore.dev> <73866.rc349223110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73866#discussion_r349232033
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9181,6 +9181,8 @@ in
>    pypy27Packages = pypy27.pkgs;
>    pypy3Packages = pypy3.pkgs;
>  
> +  manylinuxPackages = callPackage ./../development/interpreters/python/manylinux { };

hmmm, I abandon my renaming stance, but still think it should be moved to `python.manylinuxPackages`, or `python.pkgs.manylinuxPackages`
