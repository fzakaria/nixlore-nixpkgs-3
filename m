From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lalezar-fonts: init at unstable-2017-02-28
Date: Sun, 21 Apr 2019 16:33:51 +0000
Message-ID: <59402.rc277174218@nixpkgs.nixlore.dev>
In-Reply-To: <59402.rc275176470@nixpkgs.nixlore.dev>
References: <59402@nixpkgs.nixlore.dev> <59402.rc275176470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59402#discussion_r277174218
X-GitHub-Login: LinArcX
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

@veprbl Done!
