From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: 0.16.0 -> 0.18.0
Date: Fri, 23 Nov 2018 12:34:46 +0000
Message-ID: <50922.rc235928195@nixpkgs.nixlore.dev>
In-Reply-To: <50922.rc235817469@nixpkgs.nixlore.dev>
References: <50922@nixpkgs.nixlore.dev> <50922.rc235817469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50922#discussion_r235928195
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
> @@ -2,9 +2,9 @@
>  
>  buildGoPackage rec {
>    name = "skaffold-${version}";
> -  version = "0.16.0";
> +  version = "0.18.0";
>    # rev is the 0.16.0 commit, mainly for skaffold version command output
> -  rev = "78e443973ee7475ee66d227431596351cf5e2caf";
> +  rev = "34651689be78b2c6bcfbace5072b00b93661f895";

@timokau Ah, wasn't sure how simple to make it work with `buildGoPackage`. I feel like we can merge this one as is and think to enhance it as a follow-up :angel:
