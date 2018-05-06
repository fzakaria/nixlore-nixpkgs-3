From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draftsight: 2017-SP2 -> 2018-SP2, remove gstreamer
Date: Sun, 06 May 2018 12:23:20 +0000
Message-ID: <40020.rc186288688@nixpkgs.nixlore.dev>
In-Reply-To: <40020.rc186287840@nixpkgs.nixlore.dev>
References: <40020@nixpkgs.nixlore.dev> <40020.rc186287840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40020#discussion_r186288688
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/draftsight/default.nix b/pkgs/applications/graphics/draftsight/default.nix
> @@ -54,12 +85,12 @@ stdenv.mkDerivation {
>    src = requireFile {
>      name = "draftSight.deb";
>      url = "https://www.3ds.com/?eID=3ds_brand_download&uid=41&pidDown=13426&L=0";

I just added this change and that URL scheme seems to work fine for the .deb, but are maintainers okay with hotlinking like this? I vaguely recall that when I did the original PR for DraftSight last year I had discussed things with people and the preference was to avoid bypassing license screens like this.
