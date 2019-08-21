From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Wed, 21 Aug 2019 13:58:16 +0000
Message-ID: <60339.rc316200183@nixpkgs.nixlore.dev>
In-Reply-To: <60339.patch.678854f271ae@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev> <60339.patch.678854f271ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#discussion_r316200183
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -234,14 +242,16 @@ let
>        keyToUnitName = replaceChars

can't we use `escapeSystemdPath` here?
