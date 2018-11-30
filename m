From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reptyr: enable on 32-bit ARM Linux and x86 FreeBSD
Date: Fri, 30 Nov 2018 16:46:23 +0000
Message-ID: <51259.rc237925915@nixpkgs.nixlore.dev>
In-Reply-To: <51259.rc237880959@nixpkgs.nixlore.dev>
References: <51259@nixpkgs.nixlore.dev> <51259.rc237880959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51259#discussion_r237925915
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/reptyr/default.nix b/pkgs/os-specific/linux/reptyr/default.nix
> @@ -20,9 +20,14 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = ["PREFIX=$(out)"];
>    meta = {

Done.
