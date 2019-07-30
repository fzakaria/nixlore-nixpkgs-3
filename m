From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Tue, 30 Jul 2019 21:58:28 +0000
Message-ID: <64400.c516611918@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-516611918
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, that is about finding again only again.

However, when using CMP0060 additionally, it then links fine.
But fails when starting:

> build/bin/nvim: error while loading shared libraries: libluv.so.1: cannot open shared object file: No such file or directory

Without the policy enabled I see what you get:

> /usr/bin/ld: cannot find -lluv

Strange..
