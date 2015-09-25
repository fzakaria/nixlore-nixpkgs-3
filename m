From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Fri, 25 Sep 2015 15:37:43 +0000
Message-ID: <10043.c143254355@nixpkgs.nixlore.dev>
In-Reply-To: <10043@nixpkgs.nixlore.dev>
References: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043#issuecomment-143254355
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not notice before, but if you look at the source of
`fetchFromGitHub` in `all-packages.nix` you'll notice that `src` in
`highlight-indentation` can be re written as `fetchFromGitHub` with
`rev = "v${version}";`.
