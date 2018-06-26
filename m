From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] 1password: check binary code signature during build
Date: Tue, 26 Jun 2018 18:22:11 +0000
Message-ID: <42580.c400414576@nixpkgs.nixlore.dev>
In-Reply-To: <42580@nixpkgs.nixlore.dev>
References: <42580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42580#issuecomment-400414576
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that would be nice:

I'm currently in the process of upgrading the trezor bridge: the release
tagged commit is signed but the hash I'm getting from fetchFromGitHub is
not. I'm trying to re-create the hash with nix-hash without any luck.

It would be cool if there was a way to provide a public key to fetchgit,
which would verify the commit with git-verify-commit after checkout.
