From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tasty-rerun build failure
Date: Sat, 05 Jan 2019 13:31:11 +0000
Message-ID: <53384.c451655489@nixpkgs.nixlore.dev>
In-Reply-To: <53384@nixpkgs.nixlore.dev>
References: <53384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53384#issuecomment-451655489
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tasty-rerun` builds on master, so this should get fixed when the channel advances next. `git-annex` is a different issue: it won't build with ghc 8.6 until upstreams makes relevant changes. In the meantime, `haskell.packages.ghc844.git-annex` should build and work normally. This should probably be a separate issue.
