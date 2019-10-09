From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's lib/links causes conflicts on Darwin
Date: Wed, 09 Oct 2019 13:03:26 +0000
Message-ID: <41069.c539991186@nixpkgs.nixlore.dev>
In-Reply-To: <41069@nixpkgs.nixlore.dev>
References: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069#issuecomment-539991186
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had the same problem, but with a conflict between stack and cabal-install.

An interesting thing is that both are symlinks that point to the same file. If nix would look at where symlinks point during a conflict, these problems would go away.
