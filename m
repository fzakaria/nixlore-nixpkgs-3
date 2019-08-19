From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 08:52:34 +0000
Message-ID: <66762.c522476247@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522476247
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have opinions on Hydra resource mangement, I am just trying to codify the current state (and prepare the language for evolving the description)!

What is the likely use case where Nixpkgs is used, Python3 is used but glibc is not used at all? Does Python3 path itself get smaller just because of switching to musl (not because of a finer tuning of configuration)?
