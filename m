From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safety: init at 1.8.5
Date: Fri, 24 Jan 2020 00:23:09 +0000
Message-ID: <78258.rc370423274@nixpkgs.nixlore.dev>
In-Reply-To: <78258.rc370423044@nixpkgs.nixlore.dev>
References: <78258@nixpkgs.nixlore.dev> <78258.rc370423044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78258#discussion_r370423274
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/safety/default.nix b/pkgs/tools/security/safety/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, python3Packages }:

the package set can be accessed with `python3.pkgs`
