From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix{Flakes,Unstable}/update-1
Date: Fri, 30 Aug 2019 12:29:04 +0000
Message-ID: <67718.rc319489518@nixpkgs.nixlore.dev>
In-Reply-To: <67718.rc319484051@nixpkgs.nixlore.dev>
References: <67718@nixpkgs.nixlore.dev> <67718.rc319484051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67718#discussion_r319489518
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -181,12 +181,12 @@ in rec {
>  
>    nixUnstable = lib.lowPrio (callPackage common rec {
>      name = "nix-2.3${suffix}";
> -    suffix = "pre6779_324a5dc9";
> +    suffix = "pre6779_84de821";

Where does that part of the suffix come from, looking at the source there doesn't seem to be a reference to `6779` anywhere in either commit?
