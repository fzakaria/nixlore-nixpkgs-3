From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.base_4_12_0_0 broken
Date: Fri, 11 Oct 2019 08:56:21 +0000
Message-ID: <70920.c540979156@nixpkgs.nixlore.dev>
In-Reply-To: <70920@nixpkgs.nixlore.dev>
References: <70920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70920#issuecomment-540979156
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Do you think it would be worthwhile for me to try to figure out how to get `base_4_12_0_0` to build correctly?

No, I don't think that there's anything useful that one can do with `base_4_12_0_0`. Even if it it were to compile, it wouldn't be good for anything. Using `ghc` with any `base` library other than the one it contains doesn't much sense.
