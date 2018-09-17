From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: added argon2 option for php 7.2+
Date: Mon, 17 Sep 2018 16:13:55 +0000
Message-ID: <46785.c422077507@nixpkgs.nixlore.dev>
In-Reply-To: <46785@nixpkgs.nixlore.dev>
References: <46785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46785#issuecomment-422077507
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Looks good to me, I'm fine with backporting this since it's supported by upstream and is in general a good feature. I don't know about other's opinions though.

If you backport this, make sure to not bring the php72 and php71 updates to 7.1.10 and 7.1.22 because of this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/default.nix#L40-L43
