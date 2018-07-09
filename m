From: "waynr" <waynr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Mon, 09 Jul 2018 02:57:08 +0000
Message-ID: <43227.rc200871257@nixpkgs.nixlore.dev>
In-Reply-To: <43227.rc200859513@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev> <43227.rc200859513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227#discussion_r200871257
X-GitHub-Login: waynr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, go }:

Okay, I'm trying to rebuild without it but removing it doesn't seem to invalidate the already-built binary.
