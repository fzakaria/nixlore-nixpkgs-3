From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Sun, 21 May 2017 16:32:32 +0000
Message-ID: <25658.rc117636863@nixpkgs.nixlore.dev>
In-Reply-To: <25658.patch.5e7b4dd83bc4@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev> <25658.patch.5e7b4dd83bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#discussion_r117636863
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -47,8 +48,6 @@ let
>  
>      atdgen = callPackage ../development/ocaml-modules/atdgen { };
>  
> -    base = callPackage ../development/ocaml-modules/base { };

Do removed packages need a deprecation period?
