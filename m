From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Wed, 12 Sep 2018 06:48:52 +0000
Message-ID: <46162.c420532218@nixpkgs.nixlore.dev>
In-Reply-To: <46162@nixpkgs.nixlore.dev>
References: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162#issuecomment-420532218
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also in the posts above people suggested applying a path to the original module, I suppose that implies maintaining a "custom" version of nixpkgs to which we can apply changes on top?

If you are going to stick with nix, having a local checkout is the way to go. I have my own nixos-unstable  with some patches on top of the official nixos-unstable so I cherrypicked the change. An alternative is to rollback/use previous generations.
