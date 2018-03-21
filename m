From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Wed, 21 Mar 2018 20:23:43 +0000
Message-ID: <37494.rc176225771@nixpkgs.nixlore.dev>
In-Reply-To: <37494.patch.0c95dee8cb44@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev> <37494.patch.0c95dee8cb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#discussion_r176225771
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
> @@ -0,0 +1,36 @@
> +{ mkDerivation, stdenv,
> +  fetchFromGitHub,
> +  cmake, extra-cmake-modules, gnumake,
> +
> +  pass, pass-otp ? null, krunner,

Why `pass-otp` is optional? It seems to me this is not necessary
