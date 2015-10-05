From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't build rss2irc from haskellPackages
Date: Mon, 05 Oct 2015 16:12:45 +0000
Message-ID: <10240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10240
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -iA nixos.haskellPackages.rss2irc
```

output:

```
Preprocessing executable 'rss2irc' for rss2irc-1.0.6...

Feed.hs:24:8:
    Could not find module ‘Network.URI’
    It is a member of the hidden package ‘network-uri-2.6.0.3@netwo_8g2FaihlDOW7yH7DhmRvHt’.
    Perhaps you need to add ‘network-uri’ to the build-depends in your .cabal file.
    Use -v to see a list of the files searched for.
builder for ‘/nix/store/mw7ai3bngizdcasgajqsdmi22nmyk49s-rss2irc-1.0.6.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10240
