From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: cross compilation of glibc fails
Date: Sat, 22 Feb 2020 19:13:10 +0000
Message-ID: <80754.c589988793@nixpkgs.nixlore.dev>
In-Reply-To: <80754@nixpkgs.nixlore.dev>
References: <80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80754#issuecomment-589988793
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not sure the best way to deal with this. Perhaps we can set `NIX_BUILD_LDFLAGS` instead of `NIX_LDFLAGS`.

/cc @Ericson2314 @lnl7
