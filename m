From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/fish: generate autocompletions from man pages"
Date: Wed, 27 Feb 2019 02:07:36 +0000
Message-ID: <56439.c467694224@nixpkgs.nixlore.dev>
In-Reply-To: <56439@nixpkgs.nixlore.dev>
References: <56439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56439#issuecomment-467694224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I added some tests. The old PR is also part of the 19.03 branch, so we should probably revert there too or alternatively merge #56446 lest it will throw errors just as unstable did.
I guess you can also close the issue, at least as soon as unstable updates.
