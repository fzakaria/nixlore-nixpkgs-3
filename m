From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPkgs tries to rm on read-only filesystem
Date: Fri, 30 Jan 2015 09:38:21 +0000
Message-ID: <6063.c72176163@nixpkgs.nixlore.dev>
In-Reply-To: <6063@nixpkgs.nixlore.dev>
References: <6063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6063#issuecomment-72176163
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pcre` is not a valid Haskell package name.

You might want to consider switching to the `haskell-ng` package set, which doesn't have these problems anmore.
