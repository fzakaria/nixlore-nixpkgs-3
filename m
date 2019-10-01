From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 0.5.0
Date: Tue, 01 Oct 2019 17:50:22 +0000
Message-ID: <67542.rc330190252@nixpkgs.nixlore.dev>
In-Reply-To: <67542.rc317923360@nixpkgs.nixlore.dev>
References: <67542@nixpkgs.nixlore.dev> <67542.rc317923360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67542#discussion_r330190252
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, fetchFromGitHub, glibcLocales
> +, cmake, eigen, openmpi, gtest, python3

removed unneeded, they get pulled down as part of the submodules.
