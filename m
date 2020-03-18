From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Wed, 18 Mar 2020 18:30:28 +0000
Message-ID: <82342.r377131798@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#pullrequestreview-377131798
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

FWIW, I built a few packages that I use (`hyperfine`, `alacritty`, and `ripgrep`) with this patch applied and it was all sunshine and rainbows. No more compiling 250+ dependencies twice for a test run!

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
