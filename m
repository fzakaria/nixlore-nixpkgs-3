From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest nixos module: fix VBoxService systemd service
Date: Thu, 17 Sep 2015 10:41:51 +0000
Message-ID: <9876.c141040212@nixpkgs.nixlore.dev>
In-Reply-To: <9876@nixpkgs.nixlore.dev>
References: <9876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9876#issuecomment-141040212
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm going a different route and try to fix (or backport) `systemd-detect-virt`.
