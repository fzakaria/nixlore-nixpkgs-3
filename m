From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile gtk2hs-buildtools with GHCJS
Date: Wed, 23 Sep 2015 03:28:39 +0000
Message-ID: <9175.c142480204@nixpkgs.nixlore.dev>
In-Reply-To: <9175@nixpkgs.nixlore.dev>
References: <9175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9175#issuecomment-142480204
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#10011 adds support for a more recent GHCJS suite (what used to be called `improved-base`, which just got renamed to `master` upstream). That doesn't fix the issue with `ghcjs-dom`, I'll send another pull-request for that later.
