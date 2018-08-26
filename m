From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Throw error for removed nix-repl attribute
Date: Sun, 26 Aug 2018 00:29:27 +0000
Message-ID: <45636.c416005258@nixpkgs.nixlore.dev>
In-Reply-To: <45636@nixpkgs.nixlore.dev>
References: <45636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45636#issuecomment-416005258
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: lt was removed. It's no longer maintained. People will notice. Maybe mention it in the release notes.
As an entire project, I think we're really bad at getting rid of old stuff. Adding more code to give hints about things that were removed goes in the wrong direction IMO.

Btw, we should really and finally drop nix 1 support in 18.09...
