From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Libtiger fix on Darwin
Date: Mon, 13 Nov 2017 19:17:29 +0000
Message-ID: <31591.r76217166@nixpkgs.nixlore.dev>
In-Reply-To: <31591@nixpkgs.nixlore.dev>
References: <31591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31591#pullrequestreview-76217166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/7n9np8d5jgngphblzvl2zbxjvi93as31-libtiger-0.3.4.drv
these paths will be fetched (0.41 MiB download, 0.50 MiB unpacked):
  /nix/store/cqr1nbqq7b7kl7rafdpcxm19nn6d8nn0-libkate-0.3.8
  /nix/store/ynibzr9pq07xqpymjl3nrs843hym18gc-libtiger-0.3.4.tar.gz
copying path '/nix/store/ynibzr9pq07xqpymjl3nrs843hym18gc-libtiger-0.3.4.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/cqr1nbqq7b7kl7rafdpcxm19nn6d8nn0-libkate-0.3.8' from 'https://cache.nixos.org'...
error: a 'x86_64-darwin' is required to build '/nix/store/7n9np8d5jgngphblzvl2zbxjvi93as31-libtiger-0.3.4.drv', but I am a 'x86_64-linux'
```
