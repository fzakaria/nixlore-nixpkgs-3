From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.2 -> 1.8.3
Date: Thu, 14 Jun 2018 22:09:00 +0000
Message-ID: <42044.c397453581@nixpkgs.nixlore.dev>
In-Reply-To: <42044@nixpkgs.nixlore.dev>
References: <42044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42044#issuecomment-397453581
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build libgcrypt

Trying to get an successful darwin build.

@NixOS/darwin-maintainers Could you try if this upgrade works on your machines?

I'd like to have this pushed out sooner then later to fix an side-channel attack on private ECDSA keys.
