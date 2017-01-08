From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin-osd: 0.1.0 -> 0.2.0
Date: Sun, 08 Jan 2017 22:56:35 +0000
Message-ID: <21655.rc95091180@nixpkgs.nixlore.dev>
In-Reply-To: <21655.patch.1e44d281bd2f@nixpkgs.nixlore.dev>
References: <21655@nixpkgs.nixlore.dev> <21655.patch.1e44d281bd2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21655#discussion_r95091180
X-GitHub-Login: Mic92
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

Could you change the version number the same or change to `-unstable-<year>-<month>-<day>` scheme. Otherwise this would irritate users.
