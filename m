From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Sun, 11 Jun 2017 17:56:30 +0000
Message-ID: <24692.c307645616@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-307645616
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bug when you depend on a library that is linked with gold: https://ghc.haskell.org/trac/ghc/ticket/13810#comment:3
