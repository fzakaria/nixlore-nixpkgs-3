From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: init at 1.5.4pre
Date: Sat, 15 Jul 2017 05:41:39 +0000
Message-ID: <27376.rc127577412@nixpkgs.nixlore.dev>
In-Reply-To: <27376.rc127558159@nixpkgs.nixlore.dev>
References: <27376@nixpkgs.nixlore.dev> <27376.rc127558159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27376#discussion_r127577412
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19145,4 +19145,6 @@ with pkgs;
>    undaemonize = callPackage ../tools/system/undaemonize {};
>  
>    houdini = callPackage ../applications/misc/houdini {};
> +
> +  duti = callPackage ../os-specific/darwin/duti {};

Actually should it be in the "Darwin" namespace? Not sure if that's only supposed to be core stuff though.
