From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable release channel 2-4 days out-of-sync from hydra
Date: Wed, 26 Feb 2020 01:58:03 +0000
Message-ID: <81081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81081
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to hydra, "trunk" has been building regularly: https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents

However, according to https://howoldis.herokuapp.com/ it's 2 days old.

And this is verified by going to https://nixos.org/channels/nixpkgs-unstable which redirects to https://releases.nixos.org/nixpkgs/nixpkgs-20.09pre214374.1fe82110feb at the time of writing.

But if we go to the read-only channel repo: https://github.com/NixOS/nixpkgs-channels/tree/nixpkgs-unstable it says it's 4 days old

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81081
