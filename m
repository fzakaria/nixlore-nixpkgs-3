From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Sun, 14 Jul 2019 11:21:15 +0000
Message-ID: <64716.rc303239251@nixpkgs.nixlore.dev>
In-Reply-To: <64716.patch.e458a3401288@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev> <64716.patch.e458a3401288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#discussion_r303239251
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, bazel, cacert, enableNixHacks ? true }:

how did you manage to eliminate the nix hacks?
