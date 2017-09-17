From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: Properly depend on autoreconfHook and pkg-config
Date: Sun, 17 Sep 2017 17:48:41 +0000
Message-ID: <29039.c330065412@nixpkgs.nixlore.dev>
In-Reply-To: <29039@nixpkgs.nixlore.dev>
References: <29039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039#issuecomment-330065412
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin @fpletz Oh, I assumed your hydra job was not pointed at this, but I guess it still is. I'm fine if you disable that, now that this is not a 17.09 priority.

-----

OTOH, this still bitrots fast, should be utterly uncontroversial, and is now better-tested than I thought. Hoping to merge Monday/Tuesday before it bit-rots again.
