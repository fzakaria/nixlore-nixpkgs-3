From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-modules/lib: rename doJailbreak
Date: Thu, 22 Dec 2022 22:29:28 +0000
Message-ID: <35278.c1363405510@nixpkgs.nixlore.dev>
In-Reply-To: <35278@nixpkgs.nixlore.dev>
References: <35278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35278#issuecomment-1363405510
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is more or less that renaming is not really an option, since we have committed ourselves to excellent backwards compatibility in `haskell.lib`. Adding another name for something may just increase the confusion.
