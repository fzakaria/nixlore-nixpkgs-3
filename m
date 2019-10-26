From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu-repo: init at 1.8.0
Date: Sat, 26 Oct 2019 09:12:25 +0000
Message-ID: <71992.rc339293257@nixpkgs.nixlore.dev>
In-Reply-To: <71992.rc339238995@nixpkgs.nixlore.dev>
References: <71992@nixpkgs.nixlore.dev> <71992.rc339238995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71992#discussion_r339293257
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mu-repo/default.nix b/pkgs/applications/misc/mu-repo/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, buildPythonApplication, pytest, git }:

Good point, fixed.
