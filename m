From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod can't find hakyll (ghc-pkg has no problem).
Date: Thu, 03 Aug 2017 06:52:25 +0000
Message-ID: <27893.c319884282@nixpkgs.nixlore.dev>
In-Reply-To: <27893@nixpkgs.nixlore.dev>
References: <27893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27893#issuecomment-319884282
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Solved** by remove cabal's `dist` directory and rebuilding.
