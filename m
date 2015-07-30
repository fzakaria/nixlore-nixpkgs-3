From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: 0.3.7.2 -> 0.3.8-3
Date: Thu, 30 Jul 2015 15:05:59 +0000
Message-ID: <8819.c126362132@nixpkgs.nixlore.dev>
In-Reply-To: <8819@nixpkgs.nixlore.dev>
References: <8819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8819#issuecomment-126362132
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to merge this, but I have some concerns:
- Ouch, that (hopefully generated!) node.nix file is almost 400 KiB!
- The last commit updates node.nix, a file which is introduced in this PR. Please squash it (or do whatever is needed to have the most linear history (within PR) without breaking git bisect).
