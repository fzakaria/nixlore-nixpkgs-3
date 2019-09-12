From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Thu, 12 Sep 2019 14:43:08 +0000
Message-ID: <68546.c530858780@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-530858780
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect that the Tor project does not distribute old versions of their software due to its security-critical nature. Also, because it is networking software, there are probably compatibility concerns.

That makes sense, however feels like a pain to have packages break when no changes are made to anything in the `.nix` world.. I'd expect that with the same expressions, ideally identical build outputs would result.

> As for the GitHub repo, it's a mess and has not updated properly in a year, so it doesn't have releases later than 8.0.2.

You mean https://github.com/TheTorProject/gettorbrowser/releases/? Yeah, I noticed that and was confused until I noticed the other mirror (https://dist.torproject.org/torbrowser/)..

Do you think it would make sense to drop the github.com repo as a mirror entirely?
