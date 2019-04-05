From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch libarchive locale handling
Date: Fri, 05 Apr 2019 04:46:20 +0000
Message-ID: <58993.rc272443282@nixpkgs.nixlore.dev>
In-Reply-To: <58993.patch.5f5dc7ee69c1@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev> <58993.patch.5f5dc7ee69c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993#discussion_r272443282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -105,6 +105,11 @@ in stdenv.mkDerivation rec {
>      sha256 = "138921kx8g6qprim558xin09xximjhsj9ss8b71ifg2m6kclym8m";
>    };

Can you add a comment with the upstream pr and why we need the patch?
