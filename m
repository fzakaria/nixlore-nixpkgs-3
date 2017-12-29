From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Fri, 29 Dec 2017 10:05:58 +0000
Message-ID: <33148.rc159043973@nixpkgs.nixlore.dev>
In-Reply-To: <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev> <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#discussion_r159043973
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchurl, buildFHSUserEnv, makeWrapper, writeScriptBin, pkgs }:

Please list each dependency as function parameter instead of taking the whole 'pkgs' set.
