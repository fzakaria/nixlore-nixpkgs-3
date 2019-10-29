From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leap-motion: init at 2.3.1
Date: Tue, 29 Oct 2019 20:29:14 +0000
Message-ID: <70522.rc340308136@nixpkgs.nixlore.dev>
In-Reply-To: <70522.patch.cb33096de1d3@nixpkgs.nixlore.dev>
References: <70522@nixpkgs.nixlore.dev> <70522.patch.cb33096de1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70522#discussion_r340308136
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/leap-motion/default.nix b/pkgs/misc/leap-motion/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    cp    ./usr/sbin/leapd           $out/bin
> +    cp    ./usr/bin/platforms/*      $out/bin/platforms
> +    cp    ./usr/bin/LeapControlPanel $out/bin
> +    cp    ./usr/bin/Recalibrate      $out/bin
> +    cp    ./usr/bin/Visualizer       $out/bin
> +
> +    cp    ./usr/bin/Playground       $out/

This should probably go to `$out/bin` as well?
