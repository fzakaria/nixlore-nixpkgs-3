From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipget: init at 0.2.5
Date: Mon, 23 Oct 2017 02:38:55 +0000
Message-ID: <30704.rc146156959@nixpkgs.nixlore.dev>
In-Reply-To: <30704.patch.562f8313e0a6@nixpkgs.nixlore.dev>
References: <30704@nixpkgs.nixlore.dev> <30704.patch.562f8313e0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30704#discussion_r146156959
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipget/default.nix b/pkgs/applications/networking/ipget/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoPackage rec {
> +  name = "ipget-${version}";
> +  version = "0.2.5";
> +  rev = "v${version}";
> +
> +  goPackagePath = "github.com/ipfs/ipget";
> +  
> +  extraSrcPaths = [

what's the relation between `fetchgx` and `fetchFromGitHub` sources?
