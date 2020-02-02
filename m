From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Sun, 02 Feb 2020 18:12:09 +0000
Message-ID: <78501.r351957557@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#pullrequestreview-351957557
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building one thing with the new behavior and one thing without:

@GrahamcOfBorg build ripgrep hexdino

As a tip to anyone testing, `hexdino` appears to be one of the smallest packages with the fewest vendored dependencies to download and compile, so it's great for fast edit -> compile -> test cycles.
