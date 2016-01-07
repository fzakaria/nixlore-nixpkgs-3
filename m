From: "akavel" <akavel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: declarative config
Date: Thu, 07 Jan 2016 23:59:04 +0000
Message-ID: <12219.c169844712@nixpkgs.nixlore.dev>
In-Reply-To: <12219@nixpkgs.nixlore.dev>
References: <12219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12219#issuecomment-169844712
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I have no idea... I've done along the way it's done for [the wpa_supplicant module](https://github.com/NixOS/nixpkgs/blob/506b491edd4937df63a2594a5d14b86d9e870710/nixos/modules/services/networking/wpa_supplicant.nix); this one also seems to keep PSKs in plaintext. I glanced over [the wpa_passphrase man page](http://linux.die.net/man/8/wpa_passphrase), but I can't understand what it does and how it can help. Anyway, there's a warning in the manual, and one's free to skip this feature and fall back to regular `nmcli`/GUI config.
