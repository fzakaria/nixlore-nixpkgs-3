From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal: init at 2.0.5
Date: Sun, 13 May 2018 09:24:44 +0000
Message-ID: <38443.c388613140@nixpkgs.nixlore.dev>
In-Reply-To: <38443@nixpkgs.nixlore.dev>
References: <38443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38443#issuecomment-388613140
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was only available in unstable because it was merged after the last release.
We do not backport all new packages. This happens mostly on popular demand.

Here is the backport to 18.03:

[detached HEAD b88d66ce058] pywal: init at 2.0.5 (#38443)
 Author: Isaac Shapira <fresheyeball@gmail.com>
 Date: Fri Apr 6 01:57:20 2018 -0600
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/graphics/pywal/default.nix

Channel updates can be tracked here: https://howoldis.herokuapp.com/
