From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Thu, 24 Jan 2019 23:02:41 +0000
Message-ID: <53668.c457391440@nixpkgs.nixlore.dev>
In-Reply-To: <53668@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#issuecomment-457391440
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes me even more confused, it shouldn't be pointing to the stdenv compiler at all in that case. If the path must exist `$out` or `${cc.cc}` would make much more sense to me.
