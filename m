From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nahid-fonts:init at v0.3.0
Date: Sun, 14 Apr 2019 22:12:13 +0000
Message-ID: <58488.rc275176547@nixpkgs.nixlore.dev>
In-Reply-To: <58488.rc275176394@nixpkgs.nixlore.dev>
References: <58488@nixpkgs.nixlore.dev> <58488.rc275176394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58488#discussion_r275176547
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6552,9 +6554,6 @@ in
>    yaft = callPackage ../applications/misc/yaft { };
>  
>    yarn = callPackage ../development/tools/yarn  { };
> -  
> -  yarn2nix = throw "Use upstream https://github.com/moretea/yarn2nix";
> -  mkYarnPackage = yarn2nix;

Previous commit gives me a conflict error. I remove those lines and conflict gone. is it right?
