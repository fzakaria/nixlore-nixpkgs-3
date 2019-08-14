From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Wed, 14 Aug 2019 19:09:44 +0000
Message-ID: <65029.rc314038012@nixpkgs.nixlore.dev>
In-Reply-To: <65029.rc313999407@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev> <65029.rc313999407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#discussion_r314038012
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -1,38 +1,28 @@
>  { stdenv, fetchurl

Yeah, that's the Darwin issue. I figured I would wait until I knew more about it.
