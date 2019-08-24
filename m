From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 17:06:27 +0000
Message-ID: <67233.rc317368457@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353914@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317368457
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16951,6 +16951,8 @@ in
>  
>    starship = callPackage ../tools/misc/starship { };
>  
> +  stig = callPackage ../applications/networking/p2p/stig { python = python3; };

Oh right then. I've pushed a final change I hope you'll approve. I count on `@FRidh` to do the right thing on time so I won't bother to mention my small opinion on the matter.

Thanks for your patience and attentiveness. I'm marking this conversation as resolved.
