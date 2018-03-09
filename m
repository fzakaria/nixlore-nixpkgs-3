From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-release: 0.6.2 -> 0.7.2
Date: Fri, 09 Mar 2018 22:54:14 +0000
Message-ID: <36543.rc173589054@nixpkgs.nixlore.dev>
In-Reply-To: <36543.rc173583145@nixpkgs.nixlore.dev>
References: <36543@nixpkgs.nixlore.dev> <36543.rc173583145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36543#discussion_r173589054
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github/github-release/default.nix b/pkgs/development/tools/github/github-release/default.nix
> @@ -7,7 +7,7 @@ let
>    metadata = assert linuxPredicate || bsdPredicate || darwinPredicate;
>      if linuxPredicate then
>        { arch = "linux-amd64";
> -        sha256 = "0b3h0d0qsrjx99kcd2cf71xijh44wm5rpm2sr54snh3f7macj2p1";
> +        sha256 = "0p0qj911nmmdj0r7wx3363gid8g4bm3my6mj3d6s4mwgh9lfisiz";
>          archiveBinaryPath = "linux/amd64"; }
>      else if bsdPredicate then
>        { arch = "freebsd-amd64";

This is an example of something my bot is too dumb to figure out. I'll add this package to the blacklist.
