From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: init at 1.5.60
Date: Sat, 19 Oct 2019 23:39:52 +0000
Message-ID: <71404.rc336757413@nixpkgs.nixlore.dev>
In-Reply-To: <71404.rc336754510@nixpkgs.nixlore.dev>
References: <71404@nixpkgs.nixlore.dev> <71404.rc336754510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71404#discussion_r336757413
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
> @@ -0,0 +1,99 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, patchelf

Thanks, I've fixed that now
