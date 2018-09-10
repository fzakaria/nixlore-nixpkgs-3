From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: broken build 1.7.1 on macos
Date: Mon, 10 Sep 2018 14:00:55 +0000
Message-ID: <46360.c419922953@nixpkgs.nixlore.dev>
In-Reply-To: <46360@nixpkgs.nixlore.dev>
References: <46360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46360#issuecomment-419922953
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vulnix is only indirectly broken. `python36Packages.BTrees` is broken.

See here: https://hydra.nixos.org/build/81027209

Currently BTree does not build with python36 and python27.
