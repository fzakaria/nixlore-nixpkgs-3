From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lalezar-fonts: init at unstable-2017-02-28
Date: Sun, 14 Apr 2019 22:09:37 +0000
Message-ID: <59402.rc275176470@nixpkgs.nixlore.dev>
In-Reply-To: <59402.patch.ab960dd75fd0@nixpkgs.nixlore.dev>
References: <59402@nixpkgs.nixlore.dev> <59402.patch.ab960dd75fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59402#discussion_r275176470
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6552,9 +6555,6 @@ in
>    yaft = callPackage ../applications/misc/yaft { };
>  
>    yarn = callPackage ../development/tools/yarn  { };
> -  
> -  yarn2nix = throw "Use upstream https://github.com/moretea/yarn2nix";
> -  mkYarnPackage = yarn2nix;

Also here
