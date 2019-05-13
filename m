From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pygame: 1.9.5 -> 1.9.6
Date: Mon, 13 May 2019 10:03:31 +0000
Message-ID: <61389.r236583551@nixpkgs.nixlore.dev>
In-Reply-To: <61389@nixpkgs.nixlore.dev>
References: <61389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61389#pullrequestreview-236583551
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nix-review pr 61389` [1](https://github.com/Mic92/nix-review)

  6 package were build:
- _20kly
  - endgame-singularity
  - frescobaldi
  - impressive
  - python27Packages.pygame
  - python37Packages.pygame

**but**
```shell
$ ./results/_20kly/bin/lightyears --version

Pygame does not appear to be installed.
Please install the latest version from http://www.pygame.org/
```
