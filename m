From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WIP: Updating mediathekview and removing zdfmediathk
Date: Sat, 14 Apr 2018 20:48:12 +0000
Message-ID: <38949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38949
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, _zdfmediathk_ seems to be a duplicate of _mediathekview_, as the upstream project is https://mediathekview.de now.

I got the recent version working mostly, but the dependency OpenJFX isn't available in nix yet. See issue #16727 for that.

My current progress can be found at https://github.com/Moredread/nixpkgs/tree/wip/mediathekview for now, until I post a PR.

@chaoflow @flosse: Are you still interested in maintaining MediathekView? Have you tried updating the package recently?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38949
