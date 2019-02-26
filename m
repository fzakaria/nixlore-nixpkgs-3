From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/fish: generate autocompletions from man pages"
Date: Tue, 26 Feb 2019 22:56:31 +0000
Message-ID: <56439.c467649441@nixpkgs.nixlore.dev>
In-Reply-To: <56439@nixpkgs.nixlore.dev>
References: <56439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56439#issuecomment-467649441
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #56432. Working on it right now but feel free to revert if you don't want to wait for the fix. I feel like the quick workaround of adding `checkCollisionContents = false` probably isn't the right thing to do.
