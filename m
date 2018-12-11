From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 11 Dec 2018 20:59:55 +0000
Message-ID: <51796.rc240788750@nixpkgs.nixlore.dev>
In-Reply-To: <51796.rc240727462@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.rc240727462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240788750
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, cmake, autoreconfHook,
> +glib, libzip, boost, libserialport, fftw, qtbase,
> +python3, check, libusb, libftdi, libudev, alsaLib,

I started as a fork from the pulseview package. You are right it's not used, I will remove it.
