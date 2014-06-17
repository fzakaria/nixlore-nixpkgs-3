From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv no longer builds on darwin due to PR #2798
Date: Tue, 17 Jun 2014 21:15:54 +0000
Message-ID: <2982.c46366376@nixpkgs.nixlore.dev>
In-Reply-To: <2982@nixpkgs.nixlore.dev>
References: <2982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2982#issuecomment-46366376
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure yet, the `gccApple` breakage has me quite confused.  I can't see how it would possibly be the grsecurity branch.

I'm going to look at the diff between master and master-reverted.
