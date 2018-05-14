From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nix->plist serialization functions
Date: Mon, 14 May 2018 18:59:13 +0000
Message-ID: <40508.c388926060@nixpkgs.nixlore.dev>
In-Reply-To: <40508@nixpkgs.nixlore.dev>
References: <40508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40508#issuecomment-388926060
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do this conversion in xcbuild but it’s not exported (yet). I’m just using plutil & Nix’s toJSON support though.

Does the direct conversion work for most cases? It’s probably more efficient than NIX->JSON->PLIST
