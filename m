From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update pykms to 20190611, adapt pykms service
Date: Sat, 29 Feb 2020 11:27:23 +0000
Message-ID: <80363.c592935510@nixpkgs.nixlore.dev>
In-Reply-To: <80363@nixpkgs.nixlore.dev>
References: <80363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80363#issuecomment-592935510
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couple of things:
>     1. You need to do `git cherry-pick -x [commit]` to get the reference
>     2. We also need the nixos changes as the binary name has changed: [08f6831](https://github.com/NixOS/nixpkgs/commit/08f68313a47a2093dc0f408a706b2c125bc59c95) and [81cd220](https://github.com/NixOS/nixpkgs/commit/81cd220c67154ee7f7aaa4ea842a86fc39944d7f)

I added cherry-pick references, and added [81cd220](https://github.com/NixOS/nixpkgs/commit/81cd220c67154ee7f7aaa4ea842a86fc39944d7f). I don't think [08f6831](https://github.com/NixOS/nixpkgs/commit/08f68313a47a2093dc0f408a706b2c125bc59c95) is applicable: it's a tree-wide change which is orthogonal to the changes in question.
