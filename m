From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox, firefox-bin: 59.0.2 -> 59.0.3, firefox-esr: 2.7.3esr -> 52.7.4esr
Date: Sat, 12 May 2018 09:45:58 +0000
Message-ID: <40006.c388543596@nixpkgs.nixlore.dev>
In-Reply-To: <40006@nixpkgs.nixlore.dev>
References: <40006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40006#issuecomment-388543596
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 you probably have to pick bcb1f176fbcbd9a23860d5050fccc97518b1c50e since the aarch64 build is failing (on stable) with the newer nss.

Let us see what OfBorg says about it…

@GrahamcOfBorg build nss
