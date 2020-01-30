From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 30 Jan 2020 11:23:12 +0000
Message-ID: <78810.c580208638@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-580208638
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah I see. But I doubt this would be possible since mastodon is using yarn and not npm.
> It would be nice to see support for this kind of optimization in yarn2nix, possibly also sharing the node packages expression with node2nix.

Do both not use a `packages.json`. It thought that this could be read by npm as well.
