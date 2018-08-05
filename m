From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.23.3 -> 0.23.6
Date: Sun, 05 Aug 2018 14:16:58 +0000
Message-ID: <44480.c410523144@nixpkgs.nixlore.dev>
In-Reply-To: <44480@nixpkgs.nixlore.dev>
References: <44480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44480#issuecomment-410523144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44480&attempt_id=d82cd973-d96c-4e2e-a411-06cd387b06e6)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sx62jwf3m9da1a0fcz7kdkycrp3qy46c-ruby2.4.4-solargraph-0.23.6
patching script interpreter paths in /nix/store/sx62jwf3m9da1a0fcz7kdkycrp3qy46c-ruby2.4.4-solargraph-0.23.6
/nix/store/sx62jwf3m9da1a0fcz7kdkycrp3qy46c-ruby2.4.4-solargraph-0.23.6/lib/ruby/gems/2.4.0/gems/solargraph-0.23.6/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/qzixvnzdq18g3jmc9yb1jk25bc9z8q91-ruby-2.4.4/bin/ruby"
/nix/store/sx62jwf3m9da1a0fcz7kdkycrp3qy46c-ruby2.4.4-solargraph-0.23.6/lib/ruby/gems/2.4.0/gems/solargraph-0.23.6/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/qzixvnzdq18g3jmc9yb1jk25bc9z8q91-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/sx62jwf3m9da1a0fcz7kdkycrp3qy46c-ruby2.4.4-solargraph-0.23.6...
building '/nix/store/6janj1smxxkkik2rnvadcvhwj1r031jn-solargraph-0.23.6.drv'...
created 83 symlinks in user environment
building '/nix/store/ab159gcwvmrfcz2hfmadzaaadbsiaj86-solargraph-0.23.6.drv'...
/nix/store/kpwr3rzb8qzg1pkxqp63vzwl34a2k9i0-solargraph-0.23.6
```
