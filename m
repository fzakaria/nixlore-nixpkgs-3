From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: init at 1.5.4pre
Date: Sat, 15 Jul 2017 05:41:04 +0000
Message-ID: <27376.rc127577402@nixpkgs.nixlore.dev>
In-Reply-To: <27376.rc127558159@nixpkgs.nixlore.dev>
References: <27376@nixpkgs.nixlore.dev> <27376.rc127558159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27376#discussion_r127577402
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

I can try to find a better place for it. It used to be categorical then alphabetical, right? I guess it's a "tool" but I've never really liked the categories.
