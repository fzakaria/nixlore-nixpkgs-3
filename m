From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Tue, 14 May 2019 21:11:12 +0000
Message-ID: <61509.rc284002180@nixpkgs.nixlore.dev>
In-Reply-To: <61509.patch.a5f60140201e@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev> <61509.patch.a5f60140201e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#discussion_r284002180
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5867,8 +5867,6 @@ in
>  
>    soundkonverter = kdeApplications.callPackage ../applications/audio/soundkonverter {};
>  
> -  souper = callPackage ../development/compilers/souper { };

Can you put a `souper = throw "<reason for removal>";`? I don't like removing things without any trace.
