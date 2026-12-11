From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Fri, 11 Dec 2026 14:19:56 +0000
Message-ID: <595660.rc4888948681@nixpkgs.nixlore.dev>
In-Reply-To: <595660.rc4818035685@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.rc4818035685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4888948681
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211141956.zjcqNOS2oz4p2-9SC_2ShRbYIUQkArTVT_BCsiAuLM4@z>

> diff --git a/pkgs/build-support/fetchgit/deterministic-git b/pkgs/build-support/fetchgit/deterministic-git

I'm not managing to spot any out-of-tree usage that isn't an outdated Nixpkgs fork or an implementation that doesn't depend on Nixpkgs in the first place.  flutter.nix's readme says it's obsolete itself.

I lean slightly towards not adding a release note: I don't think `deterministic-git` has ever been a documented interface, and I'd rather keep the release notes to things that are more likely to be breaking. But that's only a very slight lean; I'd be happy to do it if it gets the PR over the line!
