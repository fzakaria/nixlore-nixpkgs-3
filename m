From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerpipe: 1.2.7 -> 1.9.4
Date: Sun, 24 Aug 2025 16:51:27 +0000
Message-ID: <424067.r3149439347@nixpkgs.nixlore.dev>
In-Reply-To: <424067@nixpkgs.nixlore.dev>
References: <424067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424067#pullrequestreview-3149439347
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250824165127.zHbMCVlrarR4saruVHOjTuJkRwjbK6HREBk7xHeAO9c@z>

Changes requested.

This sounds like it's a blocker:

> also a side note: we have to dumb down this package here and use the build artifacts from GitHub directly as power pipe has changed their build structure and introduced a Makefile
With multiple targets
