From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.15 -> 1.0.16
Date: Tue, 17 Jul 2018 10:15:31 +0000
Message-ID: <43653.rc202967703@nixpkgs.nixlore.dev>
In-Reply-To: <43653.rc202967501@nixpkgs.nixlore.dev>
References: <43653@nixpkgs.nixlore.dev> <43653.rc202967501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43653#discussion_r202967703
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/scantailor/advanced.nix b/pkgs/applications/graphics/scantailor/advanced.nix
> @@ -4,46 +4,23 @@
> [...]
> -    mkdir -p $out/share/applications
> -    cp $desktopItem/share/applications/* $out/share/applications/
> -    for entry in $out/share/applications/*.desktop; do
> -      substituteAllInPlace $entry
> -    done
> -  '';
> -
> -  desktopItem = makeDesktopItem {

Yes, it does.
