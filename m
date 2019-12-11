From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Wed, 11 Dec 2019 13:38:54 +0000
Message-ID: <71052.rc356602423@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc339336648@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc339336648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r356602423
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,68 @@
> [...]
> +              Shift_L,   Up,   Shift_L|Button4, 4
> +              Shift_L,   Down, Shift_L|Button5, 4
> +              Control_L, Up,   Control_L|Button4
> +              Control_L, Down, Control_L|Button5
> +            ''';
> +          '';
> +          description = '''
> +            Window's translation rules.

Maybe `Window class translation rules.` since that's what is being matched?
