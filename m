From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove maintainers dockerfile
Date: Tue, 02 Aug 2016 14:15:51 +0000
Message-ID: <17382.c236917744@nixpkgs.nixlore.dev>
In-Reply-To: <17382@nixpkgs.nixlore.dev>
References: <17382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17382#issuecomment-236917744
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas I had issues with `readline` when using the docker tools.
This image also does not have any global paths apart from `/bin/sh` and `/usr/bin/env`, just like nixos.
