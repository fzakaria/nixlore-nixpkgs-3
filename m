From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Fri, 23 Mar 2018 07:48:06 +0000
Message-ID: <37494.rc176658409@nixpkgs.nixlore.dev>
In-Reply-To: <37494.rc176225771@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev> <37494.rc176225771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#discussion_r176658409
X-GitHub-Login: ysndr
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

Judging by it's [readme](https://github.com/akermu/krunner-pass/blob/master/README.md) it can optionally be used with `pass-otp` hence the optional dependency.
