From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataract: init at 1.1.0 and HEAD
Date: Mon, 02 Jan 2017 11:30:18 +0000
Message-ID: <21307.rc94310895@nixpkgs.nixlore.dev>
In-Reply-To: <21307.patch.dbf89d6dec5a@nixpkgs.nixlore.dev>
References: <21307@nixpkgs.nixlore.dev> <21307.patch.dbf89d6dec5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21307#discussion_r94310895
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -717,6 +717,9 @@ in
>  
>    capstone = callPackage ../development/libraries/capstone { };
>  
> +  cataract      = callPackage ../applications/misc/cataract { };
> +  cataract-head = callPackage ../applications/misc/cataract/head.nix { };

Usually we use the word `unstable` to instead of `head` to denote unreleased versions.
