From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell lens: don't run doctests
Date: Sat, 27 Jun 2015 09:56:17 +0000
Message-ID: <8523.c116000378@nixpkgs.nixlore.dev>
In-Reply-To: <8523@nixpkgs.nixlore.dev>
References: <8523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8523#issuecomment-116000378
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'd rather not disable the test suite for a package that's as central as lens is. Users who don't want to run it can easily add a `dontCheck` override in `~/.nixpkgs/config.nix` to disable the tests locally, but IMHO the central builds _should_ execute those tests.
