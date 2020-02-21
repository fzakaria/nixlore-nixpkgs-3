From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Fri, 21 Feb 2020 15:05:30 +0000
Message-ID: <77362.rc382630992@nixpkgs.nixlore.dev>
In-Reply-To: <77362.rc382575593@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev> <77362.rc382575593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#discussion_r382630992
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19560,6 +19560,10 @@ in
>  
>    iksemel = callPackage ../development/libraries/iksemel { };
>  
> +  imag = callPackage ../applications/office/imag {

I'm not sure either. It would certainly fit both, because its scope is PIM in general... I tend to prefer `applications/misc` though, as a "diary" for example is certainly not "office" :smile:
