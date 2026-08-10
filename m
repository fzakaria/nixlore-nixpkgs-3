From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: allow routes to overlap with other routes
Date: Mon, 10 Aug 2026 12:57:07 +0000
Message-ID: <66689.c5240589733@nixpkgs.nixlore.dev>
In-Reply-To: <66689@nixpkgs.nixlore.dev>
References: <66689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66689#issuecomment-5240589733
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be superseded by #256565, which added the configurable `networking.wireguard.interfaces.<name>.metric`option for this use case without forcing a fixed metric or changing "route replace" to "route add".
