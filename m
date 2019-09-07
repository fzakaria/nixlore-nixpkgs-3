From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP nixos/sks: init script: build from .{gpg=>pgp} files
Date: Sat, 07 Sep 2019 16:03:53 +0000
Message-ID: <68238.r285177219@nixpkgs.nixlore.dev>
In-Reply-To: <68238@nixpkgs.nixlore.dev>
References: <68238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68238#pullrequestreview-285177219
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the fixes :)

Unfortunately this module most likely only works well for small standalone keyservers atm. #24516 might also be interesting if you're trying to setup a synchronizing keyserver.
