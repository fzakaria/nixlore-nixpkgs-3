From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib: introduce `forEach` = flip map
Date: Mon, 05 Aug 2019 11:35:09 +0000
Message-ID: <64723.c518198363@nixpkgs.nixlore.dev>
In-Reply-To: <64723@nixpkgs.nixlore.dev>
References: <64723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64723#issuecomment-518198363
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @edolstra renamed.

Now `forEach` is called 10 times during
```
$ nix-instantiate ./nixos/ --arg configuration '{ boot.isContainer = true; }' -A system
```
