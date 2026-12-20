From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025-final -> 2026.20261101
Date: Sun, 20 Dec 2026 20:57:27 +0000
Message-ID: <582441.r6432403827@nixpkgs.nixlore.dev>
In-Reply-To: <582441@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441#pullrequestreview-6432403827
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great job, thanks! Could you please make the changes I suggested?

I also recommend updating to... 18 December before completing all the tests and merging. That's the last version with the complete texlive.tlpdb. From 19 December, some of the metadata is shipped in a different file, and I'll have to rewrite the whole tl2nix.sed nonsense to stitch them together. I am not going to enjoy it!
