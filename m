From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Bitcoin and its MiniUPnPc dependency
Date: Mon, 30 Jul 2018 04:55:29 +0000
Message-ID: <44214.rc206014852@nixpkgs.nixlore.dev>
In-Reply-To: <44214.patch.ae669ad68d0c@nixpkgs.nixlore.dev>
References: <44214@nixpkgs.nixlore.dev> <44214.patch.ae669ad68d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44214#discussion_r206014852
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
> @@ -27,8 +27,8 @@ let
>      };
>  in {
>    miniupnpc_2 = generic {
> -    version = "2.0.20171212";
> -    sha256 = "0za7pr6hrr3ajkifirhhxfn3hlhl06f622g8hnj5h8y18sp3bwff";
> +    version = "2.0.20180203";

any reason this version in particular ?
