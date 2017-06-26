From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Mon, 26 Jun 2017 21:34:12 +0000
Message-ID: <23684.rc124128083@nixpkgs.nixlore.dev>
In-Reply-To: <23684.patch.04e08388b260@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev> <23684.patch.04e08388b260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#discussion_r124128083
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -305,6 +321,16 @@ in
>                  [ -L "$i" ] && rm "$i"

Make that `rm -- "$i"`
