From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Wed, 25 Mar 2020 06:17:19 +0000
Message-ID: <46603.c603661721@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-603661721
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue several times when executing my nix expressions in different environments. Strange feeling since the whole purpose of using nix was to get rid of dependency issues. Now nix brings one in by itself. If fetchGit cannot be assumed working, why do the docs recommend it for pinning nixpkgs? Wouldn't it be better to avoid using it as much as possible?
