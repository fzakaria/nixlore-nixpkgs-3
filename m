From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hepmc3: 3.1.2 -> 3.2.0, add python support
Date: Fri, 13 Mar 2020 16:42:22 +0000
Message-ID: <82170.rc392344933@nixpkgs.nixlore.dev>
In-Reply-To: <82170.rc392027978@nixpkgs.nixlore.dev>
References: <82170@nixpkgs.nixlore.dev> <82170.rc392027978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82170#discussion_r392344933
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2327,8 +2331,6 @@ in {
>  
>    pyhcl = callPackage ../development/python-modules/pyhcl { };
>  
> -  pyhepmc = callPackage ../development/python-modules/pyhepmc { };

Thanks for reminding me about this. I've now considered this and I don't think this is needed in this particular case.
