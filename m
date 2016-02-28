From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: use relative symlinks for mailq and newaliases
Date: Sun, 28 Feb 2016 08:53:57 +0000
Message-ID: <13536.c189822481@nixpkgs.nixlore.dev>
In-Reply-To: <13536@nixpkgs.nixlore.dev>
References: <13536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13536#issuecomment-189822481
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar thanks, like this? It doesn't seem to do anything different (same hash).

```
16:52:43 phunehehe@galago phunehehe/Documents/nixpkgs nix-build -A postfix 
/nix/store/mf409pamid2m3ria2hjfi3nyz1sij6p5-postfix-3.0.3
16:52:46 phunehehe@galago phunehehe/Documents/nixpkgs nix-build -A postfix --option build-use-chroot true
/nix/store/mf409pamid2m3ria2hjfi3nyz1sij6p5-postfix-3.0.3
```

/me ticking that box too
