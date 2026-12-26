From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-du: 1.2.4 -> 1.2.6
Date: Sat, 26 Dec 2026 19:10:22 +0000
Message-ID: <607596.r6516545873@nixpkgs.nixlore.dev>
In-Reply-To: <607596@nixpkgs.nixlore.dev>
References: <607596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607596#pullrequestreview-6516545873
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226191022.GlDhgl-CdOd_jK0es8GWKhUJywsVgiadSVVZovPg5fs@z>

Approved.

This worked for me, thanks! I tested on aarch64-darwin:

```
nix build github:NixOS/nixpkgs/pull/607596/merge#nix-du
```

AI tested it on linux, seems happy.

Minor optional nits:

The pr description still talks about 1.2.5 and links to its branch, which is a little confusing since that's no longer on nix-du's master.

I'd also consider squashing this into one commit, maybe mention that 1.2.5 was essentially skipped.

Reviewed-by: ilyagr <ilyagr@users.noreply.github.com>
