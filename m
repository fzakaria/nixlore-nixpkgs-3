From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: add .desktop file and use high-res app icon
Date: Wed, 24 Apr 2019 13:12:55 +0000
Message-ID: <59915.r230098786@nixpkgs.nixlore.dev>
In-Reply-To: <59915@nixpkgs.nixlore.dev>
References: <59915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59915#pullrequestreview-230098786
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you add the commit you upstreamed as a patch like?
```
patches = [
  (fetchpatch {
    url = "https://github.com/crawl/crawl/commit/2aa1166087e44e6585b26cedf1fe81b3f3ba547f.patch"
    sha256 = "0000000000000000000000000000000000000000000000000000";
  })
];
```

And remove it from the tree?
