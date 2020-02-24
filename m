From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.telethon: 1.10.10 -> 1.11.2
Date: Mon, 24 Feb 2020 19:31:56 +0000
Message-ID: <80971.r363644314@nixpkgs.nixlore.dev>
In-Reply-To: <80971@nixpkgs.nixlore.dev>
References: <80971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80971#pullrequestreview-363644314
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the time being, this breaks `mautrix-telegram`.  We might want to wait for v0.7.2, or see if forcing the version (removing the <1.11 specifier) is acceptable.
