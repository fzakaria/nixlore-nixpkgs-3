From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Mon, 30 Dec 2019 11:22:29 +0000
Message-ID: <76578.r337075341@nixpkgs.nixlore.dev>
In-Reply-To: <76578@nixpkgs.nixlore.dev>
References: <76578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578#pullrequestreview-337075341
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes are overall fine. @zx2c4 and I had a [short chat in `#nixos`](https://logs.nix.samueldr.com/nixos/2019-12-30#2925164;) where we agreed that the question whether or not to use an assertion for linux 5.6 isn't a blocker here (sorry for delaying the merge btw!).

The kernel isn't even released yet, so if people prefer a different solution, it can be still changed later.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
