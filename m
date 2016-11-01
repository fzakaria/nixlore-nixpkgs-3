From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix libsystemd-journal
Date: Tue, 01 Nov 2016 18:18:30 +0000
Message-ID: <20061.c257648468@nixpkgs.nixlore.dev>
In-Reply-To: <20061@nixpkgs.nixlore.dev>
References: <20061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20061#issuecomment-257648468
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the reference to systemd doesn't work, however, I don't know.

I have to look into how cabal2nix references external libraries (if at all?).

> Anyhow, there are merge conflicts; could you please rebase the branch?

I noticed, yes; Is there a reason why these files are append-sorted instead of (pseudo-) alphabetically? The latter solves the merge conflict problem in e.g. python packages.
