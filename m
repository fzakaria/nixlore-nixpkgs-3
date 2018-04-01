From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 02:24:10 +0000
Message-ID: <38149.rc178446449@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.2a80d83f59ee@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.2a80d83f59ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>      "--with-system-libav";

Can be removed.
