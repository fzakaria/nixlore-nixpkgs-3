From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails silently: nix-env -v -i -A nixos.oraclejdk8
Date: Sun, 15 Apr 2018 11:31:11 +0000
Message-ID: <38952.c381399283@nixpkgs.nixlore.dev>
In-Reply-To: <38952@nixpkgs.nixlore.dev>
References: <38952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38952#issuecomment-381399283
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the looks of it, this is actually because it's unfree. See https://nixos.wiki/wiki/FAQ/unfree for how to get it working.

Nevertheless, this should produce the same message as `nix build nixpkgs.oraclejdk8` so it's still a bug.
