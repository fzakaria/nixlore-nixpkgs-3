From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: Add the GPU driver to LD_LIBRARY_PATH.
Date: Mon, 02 Sep 2019 19:07:44 +0000
Message-ID: <67958.c527226257@nixpkgs.nixlore.dev>
In-Reply-To: <67958@nixpkgs.nixlore.dev>
References: <67958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67958#issuecomment-527226257
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, and it works. Thanks!
Since it may not be immediately obvious how to install using a downloaded package from SideFX:
```
nix-prefetch-url file:///home/jon/downloads/houdini-17.0.352-linux_x86_64_gcc6.3.tar.gz
nix-env -f $HOME/src/nixpkgs -iA houdini
```
