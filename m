From: "thoferon" <thoferon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Sun, 22 Sep 2019 15:29:21 +0000
Message-ID: <60339.rc326906683@nixpkgs.nixlore.dev>
In-Reply-To: <60339.rc316200183@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev> <60339.rc316200183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#discussion_r326906683
X-GitHub-Login: thoferon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -234,14 +242,16 @@ let
>        keyToUnitName = replaceChars

This code is not part of the PR and I'd rather not touch things that don't need to be.
