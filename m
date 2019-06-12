From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: init at 0.4.0
Date: Wed, 12 Jun 2019 18:28:42 +0000
Message-ID: <62267.rc293056426@nixpkgs.nixlore.dev>
In-Reply-To: <62267.rc292714800@nixpkgs.nixlore.dev>
References: <62267@nixpkgs.nixlore.dev> <62267.rc292714800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62267#discussion_r293056426
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, rsync }:

@aanderse Removed `rsync`.
