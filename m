From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: enable compiling with musl
Date: Mon, 21 Oct 2019 19:20:56 +0000
Message-ID: <71575.c544666690@nixpkgs.nixlore.dev>
In-Reply-To: <71575@nixpkgs.nixlore.dev>
References: <71575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544666690
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that currently there are 3 commits in this PR.  However, two of them are from other PRs, and shouldn't be included when this is merged in.

This PR should only be merged in after the following two have been merged in:

- #71560 (4845af0) enable building dbus with musl.  dbus is a dependency of cups.
- #71563 (b1b809f) enable building libusb1 with musl.  libusb1 is a dependency of cups.

The only commit that is relevant to this PR (well, `cups`), is 317cd4d.
