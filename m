From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: enable works in linux kernel 4.17 and 4.18
Date: Sat, 25 Aug 2018 19:58:52 +0000
Message-ID: <45586.c415992993@nixpkgs.nixlore.dev>
In-Reply-To: <45586@nixpkgs.nixlore.dev>
References: <45586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45586#issuecomment-415992993
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but what I was after is whether it was a deliberate change that these symbols are no longer buildable as modules, and not because say, Nixpkgs kernel config has something weird.

It appears that this is a deliberate upstream choice though: https://github.com/torvalds/linux/commit/02c7b25e5f54321b9063e18d4f52cce07f8e081d
