From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to Ceph 13
Date: Wed, 05 Sep 2018 02:18:00 +0000
Message-ID: <42830.c418577397@nixpkgs.nixlore.dev>
In-Reply-To: <42830@nixpkgs.nixlore.dev>
References: <42830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-418577397
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I ended up spending the whole weekend with family...

From what I can tell `node2nix` seems to be the way to go. I see you found it already. :smile: I was about to suggest using `package-lock.json` to get the exact versions upstream is using, but it seems they didn't include it until   
https://github.com/ceph/ceph/commit/7299ee3555d4101bb9848636706224405a054e99 (only on master currently). Hopefully `package.json` still resolves to usable versions...
