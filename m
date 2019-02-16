From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: patch sw_vers and gcc
Date: Sat, 16 Feb 2019 23:29:16 +0000
Message-ID: <55580.c464399394@nixpkgs.nixlore.dev>
In-Reply-To: <55580@nixpkgs.nixlore.dev>
References: <55580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55580#issuecomment-464399394
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep an eye on http://howoldis.herokuapp.com for a channel update and rollback in the meantime. But if you don't want to rollback your channel for some reason you can use this commit temporarily.

```
nix-env -iA neovim -f https://github.com/NixOS/nixpkgs/archive/5b0e7de0bd2f329b506a57c54c4e68af3e2a6935.tar.gz
```
