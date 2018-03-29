From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krakenx: init at 0.0.1
Date: Thu, 29 Mar 2018 10:44:37 +0000
Message-ID: <38021.rc178018894@nixpkgs.nixlore.dev>
In-Reply-To: <38021.rc177984108@nixpkgs.nixlore.dev>
References: <38021@nixpkgs.nixlore.dev> <38021.rc177984108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38021#discussion_r178018894
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/krakenx/default.nix b/pkgs/tools/system/krakenx/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3, python3Packages }:

Done. I was using `python3.pkgs` at first and forgot to remove it there %)
