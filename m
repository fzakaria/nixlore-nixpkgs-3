From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-sipsimple: 2.6.0 -> 3.0.0 (with all dependencies)
Date: Sat, 12 Mar 2016 21:15:50 +0000
Message-ID: <13858.c195810285@nixpkgs.nixlore.dev>
In-Reply-To: <13858@nixpkgs.nixlore.dev>
References: <13858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13858#issuecomment-195810285
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now succeed in building blink 2.0.0 with all dependencies. There is a new dependency on sipsimple called python-otr which I've added in a separate pull request. 

Also, there is a new release of python-gnutls which is also needed, but I think this package might affect others. Both the new dependency are not present in this pull request of sipsimple simply because I don't know which order to best submit such a layered series of commits in...
