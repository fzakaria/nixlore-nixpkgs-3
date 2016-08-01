From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Mon, 01 Aug 2016 10:53:04 +0000
Message-ID: <17316.c236549865@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-236549865
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas Expected - rustUnstable is bootstrapped from rustBeta, and rustBeta is bootstrapped from          rustStable. That's how rust bootstraps itself from now on.

`rustStable` works on my OS X box now - but cargo with segmentation fault when fetching the registry. Can someone please try it?
