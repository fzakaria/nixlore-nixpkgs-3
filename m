From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 15:40:35 +0000
Message-ID: <71389.rc336742101@nixpkgs.nixlore.dev>
In-Reply-To: <71389.r304218598@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.r304218598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r336742101
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups/default.nix b/pkgs/development/python-modules/stups/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv

unless specifically referencing something off stdenv, it's prefered to leave it out. if you need lib, then just import that directly.
```suggestion
{ lib
```
