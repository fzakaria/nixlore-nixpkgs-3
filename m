From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sun, 16 Dec 2018 11:01:44 +0000
Message-ID: <52255.c447634131@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447634131
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I got the assembler error even when building `/nix/store/62qbyv9d40kzaz6mn9v28q5l7m35gng5-ghc-8.5.20180118.drv`.

It looks like I only get it on `ghc/head.nix` which is currently at `8.5.20180118` - surprisingly old https://github.com/NixOS/nixpkgs/blob/3dbf0f9f58a672dee62a6ea776d58f8057029627/pkgs/development/compilers/ghc/head.nix#L29. Probably too old.

8.4.4 and the 8.6.* releases all built.
