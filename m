From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 13:45:43 +0000
Message-ID: <62608.rc290303333@nixpkgs.nixlore.dev>
In-Reply-To: <62608.patch.e7be5691bab4@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.patch.e7be5691bab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r290303333
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -1,30 +1,23 @@
> -{ stdenv, fetchFromGitHub, fetchpatch
> +{ stdenv, fetchFromGitHub, fetchpatch, makeWrapper

fetchpatch is no longer needed
