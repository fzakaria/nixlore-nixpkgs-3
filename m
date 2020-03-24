From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hepmc3: 3.1.2 -> 3.2.0, add python support
Date: Tue, 24 Mar 2020 19:30:10 +0000
Message-ID: <82170.rc397408545@nixpkgs.nixlore.dev>
In-Reply-To: <82170.rc392027978@nixpkgs.nixlore.dev>
References: <82170@nixpkgs.nixlore.dev> <82170.rc392027978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82170#discussion_r397408545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2327,8 +2331,6 @@ in {
>  
>    pyhcl = callPackage ../development/python-modules/pyhcl { };
>  
> -  pyhepmc = callPackage ../development/python-modules/pyhepmc { };

the other option would be to alias, but I don't like aliasing in python packages, they should reflect the name used on pypi (if available)
