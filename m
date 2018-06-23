From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:35:30 +0000
Message-ID: <42409.r131385552@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#pullrequestreview-131385552
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for working on this!

There are a few nitpicks from my side:

- Please split the build fix and the change in structure (formattedVersion moved, fetchFromGitHub, …) into separated commits
- Change the commit format so it does follow our guidelines. The messages (for this package) should start with `libtorrentRasterbar` since that is the name within `all-packages.nix`.
