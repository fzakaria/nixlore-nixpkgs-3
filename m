From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Spidermonkey 60 bump
Date: Tue, 15 Oct 2019 20:43:50 +0000
Message-ID: <71174.rc335167581@nixpkgs.nixlore.dev>
In-Reply-To: <71174.patch.18d7929e95a7@nixpkgs.nixlore.dev>
References: <71174@nixpkgs.nixlore.dev> <71174.patch.18d7929e95a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71174#discussion_r335167581
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9034,7 +9034,6 @@ in
>    } // (stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
>        stdenv = gcc6Stdenv; # with gcc-7: undefined reference to `__divmoddi4'
>    }));
> -  spidermonkey_52 = callPackage ../development/interpreters/spidermonkey/52.nix { };

Do we want aliases that throw to use the latest attribute?
