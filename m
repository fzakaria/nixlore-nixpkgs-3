From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stretchly: init at 0.19.1
Date: Wed, 17 Apr 2019 17:35:19 +0000
Message-ID: <59383.rc276355045@nixpkgs.nixlore.dev>
In-Reply-To: <59383.rc275938212@nixpkgs.nixlore.dev>
References: <59383@nixpkgs.nixlore.dev> <59383.rc275938212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59383#discussion_r276355045
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      stretchly is a cross-platform electron app that reminds you to take
> +      breaks when working on your computer. By default, it runs in your tray
> +      and displays a reminder window containing an idea for a microbreak for 20
> +      seconds every 10 minutes. Every 30 minutes, it displays a window
> +      containing an idea for a longer 5 minute break.
> +    '';
> +    homepage = https://hovancik.net/stretchly;
> +    downloadPage = https://hovancik.net/stretchly/downloads/;

I think this only makes sense for proprietary software where `fetchurl` or similar doesn't work, but it doesn't hurt I guess.
