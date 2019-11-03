From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-github: 2.3.1 -> 2.3.2
Date: Sun, 03 Nov 2019 17:49:38 +0000
Message-ID: <72731.r310830009@nixpkgs.nixlore.dev>
In-Reply-To: <72731@nixpkgs.nixlore.dev>
References: <72731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72731#pullrequestreview-310830009
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why do we have two versions of the same expression, one from pypi and another from GitHub?

Couldn't we have one at `python-modules` and alias it in `all-packages.nix` with `toPythonApplication`?
