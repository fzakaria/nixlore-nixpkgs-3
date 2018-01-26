From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otter-browser: init at 0.9.94
Date: Fri, 26 Jan 2018 00:55:24 +0000
Message-ID: <34275.rc164011603@nixpkgs.nixlore.dev>
In-Reply-To: <34275.patch.49d4e6c01875@nixpkgs.nixlore.dev>
References: <34275@nixpkgs.nixlore.dev> <34275.patch.49d4e6c01875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34275#discussion_r164011603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/otter/default.nix b/pkgs/applications/networking/browsers/otter/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, qt5, cmake, openssl, gst_all_1, fetchFromGitHub
> +, version ? "0.9.94"
> +, sourceSha ? "19mfm0f6qqkd78aa6q4nq1y9gnlasqiyk68zgqjp1i03g70h08k5"

Any particular reason for this?
A different version is usually specified using `packageOverrides`, so no need to have `version` as an argument.
