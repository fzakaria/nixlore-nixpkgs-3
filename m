From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-{,headless}-experimental: 17.79 -> 18.26
Date: Mon, 06 Apr 2020 23:50:22 +0000
Message-ID: <84523.r388692971@nixpkgs.nixlore.dev>
In-Reply-To: <84523@nixpkgs.nixlore.dev>
References: <84523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84523#pullrequestreview-388692971
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you meant `xorg`, not `xlibs`.

However, does it still work if you directly specify the libs as is done for `libGL`, `libX11`, etc.?

EDIT: Ah, `xlibs` is an alias for `xorg`. But it fails because ofborg has a step that evals without aliases, which means you have to use `xorg` directly.
