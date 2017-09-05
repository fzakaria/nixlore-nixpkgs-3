From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix git subcommands reach out to $PATH with great impurity!
Date: Tue, 05 Sep 2017 09:40:20 +0000
Message-ID: <28986.c327125390@nixpkgs.nixlore.dev>
In-Reply-To: <28986@nixpkgs.nixlore.dev>
References: <28986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28986#issuecomment-327125390
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on Linux (with git 2.14.1). It tries to execute subcommands in `$out/libexec/git-core` first, and only tries $PATH if that fails.
