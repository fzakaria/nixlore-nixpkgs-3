From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 10:05:28 +0000
Message-ID: <41894.c399392560@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399392560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=12e559bb-210a-4384-a7f3-a439300bbb5e)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```
copying path '/nix/store/1kpvmnanbjsazb7qnr826d5ggpsqkfcr-setuptools_scm-2.1.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/kn5smxzxpdlnnagkh6dhfh055df64avb-six-1.11.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/blm9py2s4gdi25mlixa5n0fs8f231cci-source' from 'https://cache.nixos.org'...
copying path '/nix/store/c2fj7ymvf2byxn4zckf8jww225zyk9y6-termcolor-1.1.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/5rabxksrblyadnvwx7bfliwcbh2mhayh-traceback2-1.4.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/ylcna50xgyiq0lsxcvymjxd7bbmpvf86-tzlocal-1.5.1.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/rw115qs8rf2ibpl8rwf3y9zzvznhs97q-unittest2-1.1.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/gl8crn9b878rb80mfv06l9fs9kdql82v-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f7zf0kxq7xpvhly1afybbrylpmc1c2h5-veryprettytable-0.8.1.tar.gz' from 'https://cache.nixos.org'...
[31;1merror:[0m all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```
