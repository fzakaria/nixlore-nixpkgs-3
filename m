From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Wed, 10 Oct 2018 22:12:13 +0000
Message-ID: <46229.c428751358@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-428751358
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Not everybody is as considerate, lots of things get merged even if it breaks the darwin build. And that's arguably fine for things that don't have a large impact or are not particularly useful. On darwin gdb doesn't work out of the box because the binary needs to be codesigned, so it's probably not a big deal.
