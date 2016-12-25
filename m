From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Sun, 25 Dec 2016 05:47:59 +0000
Message-ID: <2079.c269111186@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-269111186
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed the rebased `nixpart` branch along with working tests of `libblockdev`. Finishing the blivet tests ASAP (after sleep + work) and going to rewrite `nixpart` from scratch, because the `blivet` API changed a lot since the last time I was working on it. The upside is that the API has changed in a way that the actual implementation of `nixpart` should be only a matter of a few lines of code.
