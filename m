From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Treewide: use more HTTPS-enabled sources
Date: Sun, 25 Nov 2018 12:03:26 +0000
Message-ID: <51001.rc236070704@nixpkgs.nixlore.dev>
In-Reply-To: <51001.patch.d7d3fa9aeb1f@nixpkgs.nixlore.dev>
References: <51001@nixpkgs.nixlore.dev> <51001.patch.d7d3fa9aeb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51001#discussion_r236070704
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/driver/win-spice/default.nix b/pkgs/applications/virtualization/driver/win-spice/default.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation  {
>  
>    meta = with stdenv.lib; {

Can we add a license attribute here?
