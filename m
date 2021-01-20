From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 20 Jan 2021 15:19:57 +0000
Message-ID: <84189.c763704368@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-763704368
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you’re interested in reviving this PR, I packaged the last version of peertube (3.0.1, with "live streaming").

It’s there: https://git.immae.eu/cgit/perso/Immae/Config/Nix.git/commit/?id=ded643e14096a7cb166c78dd961cf68fb4ddb0cf

Notes:
- This packaging is probably much cleaner than my previous (beginner) work.
- It’s a flake, it probably needs some porting to nixpkgs
- I wrote tests to check that client and server run correctly, but I didn’t run it live yet (my instances are heavily patched, I need to port the patches before), so expect surprises when you try it first.
