From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20161209 -> 0.0.20161218
Date: Mon, 19 Dec 2016 12:40:01 +0000
Message-ID: <21277.c267954928@nixpkgs.nixlore.dev>
In-Reply-To: <21277@nixpkgs.nixlore.dev>
References: <21277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21277#issuecomment-267954928
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi -- upstream here.

WireGuard has never had a guarantee about protocol stability between snapshots. At some point a 1.0 will be announced, and then things will be stable. Until then, WireGuard is experimental. This has been warned in several places. Keeping old versions around is dangerous. You *must* not keep around 20161209 around.

Do not merge this pull request.
