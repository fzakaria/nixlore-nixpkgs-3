From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] djvulibre: adopt
Date: Fri, 20 Sep 2019 13:41:35 +0000
Message-ID: <69046.rc326633471@nixpkgs.nixlore.dev>
In-Reply-To: <69046.rc326455330@nixpkgs.nixlore.dev>
References: <69046@nixpkgs.nixlore.dev> <69046.rc326455330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69046#discussion_r326633471
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/djvulibre/default.nix b/pkgs/applications/misc/djvulibre/default.nix
> @@ -13,10 +13,10 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libjpeg libtiff librsvg libiconv ];
>  
>    meta = with stdenv.lib; {
> -    description = "A library and viewer for the DJVU file format for scanned images";
> +    description = "The big set of CLI tools to make/modify/optimize/show/export DJVU files";

(Wanted to underline that all needed tools are indeed in the package, if person up for it. & Thank god _set_ is not _large_.)

I love to gradually collect beloved & unique packages, who I found astray, and bring them to well-earned citizenship, like `Handbrake` (I know much about theory and practice of encoding), `qbittorrent`, `wmctrl` (draw your attention - this one is a real treasure for X11 desktops).

I love to adopt & maintain the old unique userspace-y packages, what to not love about it.
If I commit to a package as a maintainer - I indeed become a maintainer, update to major versions, control the PRs that people send into, keeping the logic of code. Current low frequency thou allows me to forget the recommendations, please sorry for that, I would improve.
