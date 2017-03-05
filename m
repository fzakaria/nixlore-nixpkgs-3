From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tldr: 1.2.0 -> 1.3.0
Date: Sun, 05 Mar 2017 21:22:19 +0000
Message-ID: <23465.rc104324807@nixpkgs.nixlore.dev>
In-Reply-To: <23465.rc104323754@nixpkgs.nixlore.dev>
References: <23465@nixpkgs.nixlore.dev> <23465.rc104323754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23465#discussion_r104324807
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
> @@ -18,10 +18,10 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Simplified and community-driven man pages";
> -    longDescription = ''
> +    longDescription = "

It was clearer to me that way because of the single quote in the description.
