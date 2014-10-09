From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read only nix store coupled with NPM global installations
Date: Thu, 09 Oct 2014 22:26:58 +0000
Message-ID: <3393.c58587766@nixpkgs.nixlore.dev>
In-Reply-To: <3393@nixpkgs.nixlore.dev>
References: <3393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3393#issuecomment-58587766
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep I've been watching that intently. It looks like one can achieve development environments by running a nix container or a nix shell and then using npm2nix there.

A side-comment, the reverse nix2npm would not be possible because nix is far more "powerful" than the JSON, so alot of things cannot be converted. Although is it possible to rip out the nix language parser out of the nix project? I want to do some manipulation on Nix using its abstract syntax tree.
