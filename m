From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat clashes with travis
Date: Thu, 17 May 2018 15:15:03 +0000
Message-ID: <40674.c389902735@nixpkgs.nixlore.dev>
In-Reply-To: <40674@nixpkgs.nixlore.dev>
References: <40674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40674#issuecomment-389902735
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a ruby gem issue. Is that LICENSE.md the only conflict?

I'll bet we can just delete that in the fixup phase.

/cc @zimbatm @aneeshusa
