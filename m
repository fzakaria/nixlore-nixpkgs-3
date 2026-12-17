From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch: add updateScript
Date: Thu, 17 Dec 2026 20:54:02 +0000
Message-ID: <603866.r6400030070@nixpkgs.nixlore.dev>
In-Reply-To: <603866@nixpkgs.nixlore.dev>
References: <603866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603866#pullrequestreview-6400030070
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm, too bad the package is not simply using github sources, then it would have been `passthru.updateScript = nix-update-script { }` :D

Reviewed-by: makefu <makefu@users.noreply.github.com>
