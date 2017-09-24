From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: add vyp as maintainer to unmaintained guile modules
Date: Sun, 24 Sep 2017 13:38:46 +0000
Message-ID: <29732.rc140656705@nixpkgs.nixlore.dev>
In-Reply-To: <29732.patch.d7d33bd17c25@nixpkgs.nixlore.dev>
References: <29732@nixpkgs.nixlore.dev> <29732.patch.d7d33bd17c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29732#discussion_r140656705
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6708,18 +6708,18 @@ with pkgs;
>  
>    jython = callPackage ../development/interpreters/jython {};

Can you also add aliases for the previous attributes to `pkgs/top-level/aliases.nix`?
