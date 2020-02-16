From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: batched rust cargoSha256 upgrades
Date: Sun, 16 Feb 2020 15:34:00 +0000
Message-ID: <80265.c586719900@nixpkgs.nixlore.dev>
In-Reply-To: <80265@nixpkgs.nixlore.dev>
References: <80265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80265#issuecomment-586719900
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, not a big fan of this approach; aside from it going into conflict (which it now has), and causing a lot of rebuilds all at once for something that's fine being an incremental gradual upgrade, there's a bystander effect on testing/approving/merging when it's a big pile of packages.  I think I'll stick to individual PRs that are more digestible, unless you prefer otherwise @jonringer.
