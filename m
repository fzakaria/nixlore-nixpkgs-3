From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby path in gitAndTools.hub
Date: Wed, 22 Oct 2014 15:31:07 +0000
Message-ID: <4575.c60103853@nixpkgs.nixlore.dev>
In-Reply-To: <4575@nixpkgs.nixlore.dev>
References: <4575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4575#issuecomment-60103853
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. I probably already rebuilt the derivation and didn't fetch it from any repo because I did a lot of nixpkgs hacking and rebuilding quite a few packages lately. :)

But just to be on the safe side, I rebuilt the derivation and the result is indeed the same as before.

Maybe something in nix itself has changed?
