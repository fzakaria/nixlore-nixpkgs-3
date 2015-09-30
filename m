From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `buildTools = [ ghcjs ];` results in file permission error
Date: Wed, 30 Sep 2015 08:04:14 +0000
Message-ID: <9802.c144320345@nixpkgs.nixlore.dev>
In-Reply-To: <9802@nixpkgs.nixlore.dev>
References: <9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9802#issuecomment-144320345
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p haskell.packages.ghcjs.ghc -p haskell.packages.ghc7102.ghc

[nix-shell:~]$ type -p ghc
/nix/store/7hnlpxpmpka84zrhyq7z11bs0q3vgak1-ghc-7.10.2/bin/ghc

[nix-shell:~]$ type -p ghcjs
/nix/store/snnrizkv6cqapmrpcn5c1900sywaxjlr-ghcjs-0.1.0/bin/ghcjs
```
