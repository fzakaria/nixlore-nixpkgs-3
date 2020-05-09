From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/build.nix: script to build all maintainer packages
Date: Sat, 09 May 2020 15:07:04 +0000
Message-ID: <86436.rc422506131@nixpkgs.nixlore.dev>
In-Reply-To: <86436.patch.14ce8b69ed7a@nixpkgs.nixlore.dev>
References: <86436@nixpkgs.nixlore.dev> <86436.patch.14ce8b69ed7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86436#discussion_r422506131
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/build.nix b/maintainers/scripts/build.nix
> @@ -0,0 +1,41 @@
> +{ pkgs ? import <nixpkgs> {}, maintainer }:

I think using relative import instead of NIX_PATH lookup is preferable.
