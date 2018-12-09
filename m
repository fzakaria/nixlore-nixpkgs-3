From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Sun, 09 Dec 2018 20:21:28 +0000
Message-ID: <51195.c445568156@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-445568156
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Long term, I'd even consider building Nix' chromium with the ungoogled patch set by default, because I imagine that most people running chromium instead of chrome, do so, to get rid of google's supervision.

There are other variants, such as the inox-patchset, bromite, iridium, I'd say choosing ungoogled-chromium by default over the other requires a consensus.
Some people might still want the safe browsing to prevent the homoglyph attack (although there is a patch that adds a flag to enable punycode). The extensions are all disabled by default, so, no flash (in 2018?) and no pdf plugins.
