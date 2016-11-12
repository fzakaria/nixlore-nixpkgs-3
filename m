From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add protobuf 3.1.0
Date: Sat, 12 Nov 2016 08:30:37 +0000
Message-ID: <20291.rc87689219@nixpkgs.nixlore.dev>
In-Reply-To: <20291.rc87582676@nixpkgs.nixlore.dev>
References: <20291@nixpkgs.nixlore.dev> <20291.rc87582676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20291#discussion_r87689219
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, version, src

Done for v3.x. Not applied for v2.x since src fetch methods are not identical across minor versions.
Thanks for your comment.
