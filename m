From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Tue, 07 Nov 2017 06:52:34 +0000
Message-ID: <31327.c342391913@nixpkgs.nixlore.dev>
In-Reply-To: <31327@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#issuecomment-342391913
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
λ darwin-rebuild build
building the system configuration...
these derivations will be built:
  /nix/store/07lca737j409pbk73wivnlqfhnw5g8f5-system-applications.drv
  /nix/store/38m8pfr4d56qrniqmg52bnl5vj0r1jhl-system-path.drv
  /nix/store/gdc4kxck99aywqrckcn7p9hrapq9h92a-darwin-system-17.09pre-git.drv
building path(s) ‘/nix/store/41qsrkc3zpfpy54mfxjyckzjjgfnyag0-system-applications’
building path(s) ‘/nix/store/zq2l39b3wcw52qnd5h7k1qw5kvkg5v2k-system-path’
Use of uninitialized value $propagated in split at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 146.
collision between `/nix/store/8w7r2nzdk13lh7jbncg4bhfz5lbp8jzz-difftodo-0.2.0/lib/links/libHSasync-2.1.1.1-8yywY4inVGRLJSCg60gBXj-ghc8.0.2.dylib' and `/nix/store/gwxnapsp50wj92y6i9ix6h5w3rpbxk47-idris-1.1.1-with-packages/lib/links/libHSasync-2.1.1.1-8yywY4inVGRLJSCg60gBXj-ghc8.0.2.dylib'
collision between `/nix/store/8w7r2nzdk13lh7jbncg4bhfz5lbp8jzz-difftodo-0.2.0/lib/links/libHSasync-2.1.1.1-8yywY4inVGRLJSCg60gBXj-ghc8.0.2.dylib' and `/nix/store/gwxnapsp50wj92y6i9ix6h5w3rpbxk47-idris-1.1.1-with-packages/lib/links/libHSasync-2.1.1.1-8yywY4inVGRLJSCg60gBXj-ghc8.0.2.dylib'
builder for ‘/nix/store/07lca737j409pbk73wivnlqfhnw5g8f5-system-applications.drv’ failed with exit code 255
cannot build derivation ‘/nix/store/gdc4kxck99aywqrckcn7p9hrapq9h92a-darwin-system-17.09pre-git.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/gdc4kxck99aywqrckcn7p9hrapq9h92a-darwin-system-17.09pre-git.drv’ failed
```
