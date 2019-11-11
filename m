From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CacheKyotoTycoon: init at 0.16
Date: Mon, 11 Nov 2019 12:20:53 +0000
Message-ID: <73204.c552423093@nixpkgs.nixlore.dev>
In-Reply-To: <73204@nixpkgs.nixlore.dev>
References: <73204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73204#issuecomment-552423093
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested CacheKyotoTycoon by loading it only:

```
nix-shell -p 'perl.withPackages(p: [p.CacheKyotoTycoon])' --run "perl -MCache::KyotoTycoon -le 'print 1'"
1
```
