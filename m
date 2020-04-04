From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Sat, 04 Apr 2020 19:58:57 +0000
Message-ID: <84150.rc403510524@nixpkgs.nixlore.dev>
In-Reply-To: <84150.rc402823119@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev> <84150.rc402823119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#discussion_r403510524
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
> @@ -0,0 +1,30 @@
> +{ mkDerivation, stdenv, lib, fetchFromGitHub, cmake, qtbase, qtquickcontrols2
> +, qtkeychain, qtmultimedia, qttools, libqmatrixclient_0_5, libQuotient, gnome3

Yeah, sorry, left in draft so people wouldn't review too closely. I just copied quaternion so there's lots of left over cruft. I'lll clean it up once it actually does something (anything) on launch.
