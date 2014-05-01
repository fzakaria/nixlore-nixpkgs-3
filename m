From: "bergmark" <bergmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Thu, 01 May 2014 11:46:20 +0000
Message-ID: <2294.c41901922@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-41901922
X-GitHub-Login: bergmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "build input"? `cabal build` or compiling fay code? On the package level `fay-base` depends on `fay`. When compiling fay code there's a two-way dependency, which is what makes it tricky.
