From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox 57.0.4 -> 58.0.1
Date: Wed, 31 Jan 2018 13:18:26 +0000
Message-ID: <34436.rc165048091@nixpkgs.nixlore.dev>
In-Reply-To: <34436.patch.495e2b0343e2@nixpkgs.nixlore.dev>
References: <34436@nixpkgs.nixlore.dev> <34436.patch.495e2b0343e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34436#discussion_r165048091
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -166,7 +171,7 @@ stdenv.mkDerivation (rec {
>    ++ flag gssSupport "negotiateauth"
>    ++ lib.optional (!ffmpegSupport) "--disable-gstreamer"
>    ++ flag webrtcSupport "webrtc"
> -  ++ lib.optional googleAPISupport "--with-google-api-keyfile=ga"
> +  ++ lib.optional googleAPISupport "--with-google-api-keyfile=/tmp/ga"

same as above.
