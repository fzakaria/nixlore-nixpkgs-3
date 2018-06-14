From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: can be built on hydra?
Date: Thu, 14 Jun 2018 09:56:42 +0000
Message-ID: <41987.c397240202@nixpkgs.nixlore.dev>
In-Reply-To: <41987@nixpkgs.nixlore.dev>
References: <41987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41987#issuecomment-397240202
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip, I'd try it.
The problem is that I have 4Gb in my /tmp, nerdfonts is ~2Gb zip download and after the download unpacks it, so I run out of space. I was able to build it on another computer, and using a local nix cache I can install it on the old computer.

Anyways, if the hydra capacity is still the same, feel free to close this PR. 
Thanks for your answer!
