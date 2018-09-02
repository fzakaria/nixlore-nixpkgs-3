From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea: move meta to each package
Date: Sun, 02 Sep 2018 15:51:00 +0000
Message-ID: <45948.c417940090@nixpkgs.nixlore.dev>
In-Reply-To: <45948@nixpkgs.nixlore.dev>
References: <45948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45948#issuecomment-417940090
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could argue that it makes sense to generalise certain meta fields like maintainers or platforms. This is done in a few places, but there's no real benefit in doing that IMHO.

@dezgeg I don't think using `src` will yield in better results, certain groups of packages don't require configuring a source because the derivation has enough information.
