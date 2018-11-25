From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Sun, 25 Nov 2018 23:30:25 +0000
Message-ID: <50965.c441483819@nixpkgs.nixlore.dev>
In-Reply-To: <50965@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#issuecomment-441483819
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting a hash issue so I think the `FetchGitHub` workaround is still needed.

```
fixed-output derivation produced path '/nix/store/g2x3lfhppx3g9lwrffjxkjwal7cz51ki-geoip2-golang' with sha256 hash '0d3kykb1xqh4a1qkpsbl7bbk1pcffshj2dvp5b3xrhyvxfs2cdxs' instead of the expected hash '0zpgpz577rghvgis6ji9l99pq87z5izbgzmnbyn3dy533bayrgpw'
```
