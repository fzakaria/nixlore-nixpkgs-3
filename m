From: "olukowski" <olukowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: 20260313 -> 20261212
Date: Sat, 19 Sep 2026 19:48:42 +0000
Message-ID: <515225.c5744824950@nixpkgs.nixlore.dev>
In-Reply-To: <515225@nixpkgs.nixlore.dev>
References: <515225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515225#issuecomment-5744824950
X-GitHub-Login: olukowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260919194842.3FYWYk7pyXZvWk846PSxNg0M1y0KvkllwWDtiNJCMN0@z>

The current 20260313 tarball has disappeared from crufty.net, so bmake is now unbuildable from source on current nixpkgs. This is reproducible with substitutes disabled on Darwin.

`curl` gets a 404 for `https://www.crufty.net/ftp/pub/sjg/bmake-20260313.tar.gz`.

This PR fixes the issue for source builds by moving to an available upstream release.
