From: "sol" <sol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parallel building of haskell projects
Date: Tue, 12 Aug 2014 10:45:48 +0000
Message-ID: <3220.c51898843@nixpkgs.nixlore.dev>
In-Reply-To: <3220@nixpkgs.nixlore.dev>
References: <3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3220#issuecomment-51898843
X-GitHub-Login: sol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Did you try something like passing `--ghc-option=-j4` to `Setup`?  If yes, do you know what the issue is here?
