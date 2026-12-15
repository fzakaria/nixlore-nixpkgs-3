From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Tue, 15 Dec 2026 12:31:08 +0000
Message-ID: <560364.r6351065474@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#pullrequestreview-6351065474
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We cannot both submit the same package via a commit, and my pull request with `python314Packages.mcap` came first. I think, the best solution in this case would be to Discard your commit `[python3Packages.mcap: init at 1.7.0](https://github.com/NixOS/nixpkgs/pull/560364/changes/11785495331815a4522e7163d0bc494717609376)` and rebase onto my pull request (especially since it’s now almost identical to mine).
