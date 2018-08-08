From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: enable working, fix fixable, disable broken tests
Date: Wed, 08 Aug 2018 19:37:26 +0000
Message-ID: <44739.c411526534@nixpkgs.nixlore.dev>
In-Reply-To: <44739@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739#issuecomment-411526534
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c

Ok. Thanks! (I have ~100 patches more if this, though. =/)

@volth

These changes are for stdenv built with `config.doCheckByDefault = true` set. Which is not recommended ATM as A LOT of stuff will fail to build. In ~5-10 more PRs on the topic it should become usable by the general public. :)

@matthewbauer

> Do you know what commands are needed from procps?

No, I didn't investigate. Does it make a difference? `procps` is `unixtools` on non-linux already anyway.
