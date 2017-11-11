From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 11 Nov 2017 18:36:44 +0000
Message-ID: <27344.rc150390288@nixpkgs.nixlore.dev>
In-Reply-To: <27344.patch.86d953ee39cf@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.patch.86d953ee39cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r150390288
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -28,9 +28,11 @@ stdenv.mkDerivation rec {
>    name = "gnuradio-${version}";
>    version = "3.7.11";

Please update version attribute.
