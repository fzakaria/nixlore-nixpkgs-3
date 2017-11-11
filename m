From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 11 Nov 2017 22:46:40 +0000
Message-ID: <27344.rc150395372@nixpkgs.nixlore.dev>
In-Reply-To: <27344.rc150390288@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.rc150390288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r150395372
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -28,9 +28,11 @@ stdenv.mkDerivation rec {
>    name = "gnuradio-${version}";
>    version = "3.7.11";

👍 
I also changed it to use fetchFromGithub
