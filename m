From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-prelude: Disable test
Date: Fri, 21 Dec 2018 14:32:57 +0000
Message-ID: <52626.c449403386@nixpkgs.nixlore.dev>
In-Reply-To: <52626@nixpkgs.nixlore.dev>
References: <52626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52626#issuecomment-449403386
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue in the `doctest` test is now resolved here: https://github.com/clash-lang/clash-compiler/commit/9f5f9302a49053e161e00b1cd42031210ed97ed2

But this fix is probably still needed until there is a new hackage release of `clash-prelude`.

Can we backport this fix to nixpkgs `18.09`? I don't know what is the process for this is.
