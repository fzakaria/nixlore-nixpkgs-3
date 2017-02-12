From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.18 -> 20170209.17b641d
Date: Sun, 12 Feb 2017 14:53:06 +0000
Message-ID: <22600.c279223576@nixpkgs.nixlore.dev>
In-Reply-To: <22600@nixpkgs.nixlore.dev>
References: <22600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-279223576
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be nice to have both keybase/kbfs clients as a separate option from the package that includes the electron app and everything.  For one, I don't think there's a way to actually build electron apps deterministically so we're stuck using the precompiled deb instead of building from source.  Also if you don't want the gui it's gonna be a really huge package just to get a couple go binaries.
