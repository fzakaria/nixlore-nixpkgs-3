From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next that includes gcc8
Date: Mon, 21 Oct 2019 00:16:02 +0000
Message-ID: <68244.c544307798@nixpkgs.nixlore.dev>
In-Reply-To: <68244@nixpkgs.nixlore.dev>
References: <68244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-544307798
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this merge broke building my builds with musl (due to a new `[-Werror=attribute-alias]` error appearing when `glibc` is being built with musl):

https://github.com/nh2/static-haskell-nix/issues/56
