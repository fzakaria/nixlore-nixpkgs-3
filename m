From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipfs: i20160112 -> 0.4.4, fetchgx
Date: Sat, 29 Oct 2016 03:28:07 +0000
Message-ID: <19931.c257068093@nixpkgs.nixlore.dev>
In-Reply-To: <19931@nixpkgs.nixlore.dev>
References: <19931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19931#issuecomment-257068093
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm I added a new `fetchgx` derivation. It's a little bit hacky as it fetches all gx dependencies and puts them into one store path, but then again those are just the sources.

What do you think?
