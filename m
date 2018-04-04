From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass does not taltk to firefox 57
Date: Wed, 04 Apr 2018 11:13:09 +0000
Message-ID: <33748.c378564610@nixpkgs.nixlore.dev>
In-Reply-To: <33748@nixpkgs.nixlore.dev>
References: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-378564610
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this same issue with firefox 59.0.1.

I have tried both firefox-bin and firefox. I'm mostly using firefox-bin because I like the Mozilla branding, but it doesn't matter that much really.

I have added `programs.browserpass.enable = true;` in my configuration. I've used browserpass in firefox a long time ago (before 57 I believe) using home-manager and still have `programs.browserpass.enable = true;` set in home-manager which successfully creates the symlink in `.mozilla/native-messaging-hosts/com.dannyvankooten.browserpass.json`.

I've just started google-chrome up to test there and that seems to work. But that won't help me that much in firefox :smile: 

output from nix-info:
`system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.0, channels(root): "nixos-18.09pre133640.ea145b68a01", nixpkgs: /etc/nixos/nixpkgs`
