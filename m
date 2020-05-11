From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyp: init at 1.0.0
Date: Mon, 11 May 2020 21:02:15 +0000
Message-ID: <87605.rc423317672@nixpkgs.nixlore.dev>
In-Reply-To: <87605.rc423188584@nixpkgs.nixlore.dev>
References: <87605@nixpkgs.nixlore.dev> <87605.rc423188584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87605#discussion_r423317672
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyp/default.nix b/pkgs/development/tools/pyp/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, python3Packages, pkgs }:

Done, thanks. I felt a bit silly adding dependencies just because of two tests, but as long as they're not in the actual closure that's okay I suppose.
