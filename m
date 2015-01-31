From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cool-old-term: rename to cool-retro-term
Date: Sat, 31 Jan 2015 00:50:24 +0000
Message-ID: <6071.c72295589@nixpkgs.nixlore.dev>
In-Reply-To: <6071@nixpkgs.nixlore.dev>
References: <6071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6071#issuecomment-72295589
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something wrong with the hash

```
output path ‘/nix/store/lq3a7hqqcxpl4105pn61s32l4phn2cjv-cool-retro-term’ should have r:sha256 hash ‘1dvj2zmzb2r4wqcgvgq2v6660bl54sihy1mjnr7rhg0jswim3w4m’, instead has  ‘042ikarg6n0c09niwrm987pkzi8xjxxdrg2nqvk9pj7lgmmkkfn1’
```

I guess it also makes sense to add an alias at the bottom of all-packages.nix to avoid breaking existing setups.
