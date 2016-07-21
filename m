From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-ghc: fix darwin issue
Date: Thu, 21 Jul 2016 12:45:41 +0000
Message-ID: <17145.c234242385@nixpkgs.nixlore.dev>
In-Reply-To: <17145@nixpkgs.nixlore.dev>
References: <17145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17145#issuecomment-234242385
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalhauge you should use a multiline string instead of the semicolons the only thing that impacts linux is the newline before/after the interpolation
