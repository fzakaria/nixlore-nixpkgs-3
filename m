From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 0.5.0
Date: Tue, 27 Aug 2019 08:04:04 +0000
Message-ID: <67542.rc317944756@nixpkgs.nixlore.dev>
In-Reply-To: <67542.rc317923360@nixpkgs.nixlore.dev>
References: <67542@nixpkgs.nixlore.dev> <67542.rc317923360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67542#discussion_r317944756
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, fetchFromGitHub, glibcLocales
> +, cmake, eigen, openmpi, gtest, python3

it's because im doing a severely reduced build of it, and i think i added them before going just doing the submodules first. I'll remove them for now.
