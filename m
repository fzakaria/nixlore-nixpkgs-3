From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Wed, 30 Aug 2017 15:17:12 +0000
Message-ID: <28621.c326023676@nixpkgs.nixlore.dev>
In-Reply-To: <28621@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#issuecomment-326023676
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize the autoMount is still broken for non-root users. I've straced both invocations and can't figure out why, even though the setuid root wrapper is being used. I'm just going to remove it if nobody else wants to help me figure out how to get it to work. I'll incorporate the 2 mountpoint options you suggest but leave them commented out, for the time being.
