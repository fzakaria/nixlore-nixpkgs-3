From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victor-mono: init at 1.2.1
Date: Tue, 09 Jul 2019 23:05:03 +0000
Message-ID: <64544.rc301828472@nixpkgs.nixlore.dev>
In-Reply-To: <64544.rc301815013@nixpkgs.nixlore.dev>
References: <64544@nixpkgs.nixlore.dev> <64544.rc301815013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64544#discussion_r301828472
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, fetchzip }:
> +
> +let
> +  version = "1.2.1";

ah, disregard then. :)

makes sense from the perspective of a tarball not really expected to have a versioning scheme :)
