From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nix->plist serialization functions
Date: Wed, 16 May 2018 22:01:54 +0000
Message-ID: <40508.c389679977@nixpkgs.nixlore.dev>
In-Reply-To: <40508@nixpkgs.nixlore.dev>
References: <40508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40508#issuecomment-389679977
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it supports everything toJSON supports. The only thing I recall missing were XML attributes.

I think this stuff should go in lib/generators.nix though. You can also rewrite xcbuild to use it if you wish.
