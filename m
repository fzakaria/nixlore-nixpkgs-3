From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Sun, 27 Oct 2019 03:01:37 +0000
Message-ID: <51079.c546657194@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-546657194
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done any further looking into this since the reversion, but, at least in the original issue, you need a dependency outside of base to trigger it, such as [`linear` in the above example](#issuecomment-442208668). The reason for this at that time was explained in [this comment](#issuecomment-442245974), and the one above it, by @Infinisil.
