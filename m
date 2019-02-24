From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luakit: add HTTPS support
Date: Sun, 24 Feb 2019 20:53:44 +0000
Message-ID: <52865.c466815873@nixpkgs.nixlore.dev>
In-Reply-To: <52865@nixpkgs.nixlore.dev>
References: <52865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52865#issuecomment-466815873
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is.  I re-tested this simple pair of commands
```
$ nix build -f https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz luakit
$ ./result/bin/luakit https://nixos.org
```
