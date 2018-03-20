From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Tue, 20 Mar 2018 03:14:34 +0000
Message-ID: <37401.rc175645470@nixpkgs.nixlore.dev>
In-Reply-To: <37401.patch.ba52ae50488d@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev> <37401.patch.ba52ae50488d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#discussion_r175645470
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/for-meta.nix b/lib/systems/for-meta.nix
> @@ -7,7 +7,7 @@ in rec {
>    inherit (lib.systems.doubles) all mesaPlatforms;
>    none = [];
>  
> -  arm     = [ patterns.isArm ];

I'll get this next if this goes through.
