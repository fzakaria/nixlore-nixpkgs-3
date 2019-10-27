From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Sun, 27 Oct 2019 12:32:10 +0000
Message-ID: <71052.rc339340196@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc339336601@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc339336601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r339340196
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,68 @@
> [...]
> +              Control_L, Down, Control_L|Button5
> +            ''';
> +          '';
> +          description = '''
> +            Window's translation rules.
> +            /etc/X11/imwheelrc is generated based on this config
> +            which means this config is global for all users.
> +            See http://imwheel.sourceforge.net/imwheel.1.html for more information.

Sounds good, use the url syntax though: `<link xlink:href="https://example.com"/>`
