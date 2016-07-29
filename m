From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Fri, 29 Jul 2016 14:38:24 +0000
Message-ID: <13566.c236198018@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-236198018
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed whole `postInstall` and still have the same problem, not sure how to investigate on this.

``` sh
grep -R /nix/store/ipgqsf1myv4fk5dd9r5pv0lgpkf5kps9-go1.6-gogs-20160728-ad7ea88 /nix/store/zmama6l4ai64adzix0bfc8lwkc81bnz9-go1.6-gogs-20160728-ad7ea88-bin
Binary file /nix/store/zmama6l4ai64adzix0bfc8lwkc81bnz9-go1.6-gogs-20160728-ad7ea88-bin/bin/gogs matches
Binary file /nix/store/zmama6l4ai64adzix0bfc8lwkc81bnz9-go1.6-gogs-20160728-ad7ea88-bin/bin/gogs-ad7ea88 matches
```

Not sure if this is OK or if this is the problem?
