From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DUP: Add a script that "diffs" nix environment generations
Date: Mon, 20 Mar 2017 12:29:17 +0000
Message-ID: <23414.c287745384@nixpkgs.nixlore.dev>
In-Reply-To: <23414@nixpkgs.nixlore.dev>
References: <23414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23414#issuecomment-287745384
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For discoverability it's best to add it as a package underneath `pkgs/tools/package-management` (like e.g. `nix-repl`). Generally package sources should not be kept in the Nixpkgs repo, but this is fairly small and it's already in the repo anyway...
