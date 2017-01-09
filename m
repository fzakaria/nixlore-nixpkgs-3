From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin-osd: 0.1.0 -> 0.2.0
Date: Mon, 09 Jan 2017 01:31:33 +0000
Message-ID: <21655.rc95095068@nixpkgs.nixlore.dev>
In-Reply-To: <21655.rc95091180@nixpkgs.nixlore.dev>
References: <21655@nixpkgs.nixlore.dev> <21655.rc95091180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21655#discussion_r95095068
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
> @@ -2,21 +2,19 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "pidgin-osd-0.1.0";
> +  name = "pidgin-osd-0.2.0";
>    src = fetchurl {
> -    url = https://github.com/mbroemme/pidgin-osd/archive/pidgin-osd-0.1.0.tar.gz;
> -    sha256 = "11hqfifhxa9gijbnp9kq85k37hvr36spdd79cj9bkkvw4kyrdp3j";
> +    url = https://github.com/edanaher/pidgin-osd/archive/pidgin-osd-0.2.0.tar.gz;
> +    sha256 = "1dfb0957wwm5zly4w4g815svhkhvjbj3dgik1lbyac8adh9ks784";

I'd be fine with `-unstable-date`, though the last commit before my changes was in 2013 and I would be surprised if there's another commit this year, so it might be a bit misleading.

But I don't follow your request to "change the version number the same" - they're both 0.2.0, and I don't see what would irritate users.  Am I missing something?
