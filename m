From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caps: fix build with glibc 2.27
Date: Thu, 12 Apr 2018 17:07:21 +0000
Message-ID: <38863.c380877740@nixpkgs.nixlore.dev>
In-Reply-To: <38863@nixpkgs.nixlore.dev>
References: <38863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38863#issuecomment-380877740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38863&attempt_id=9e520d83-1cf6-4659-a875-a605e25ed10a)

Attempted: caps

Partial log (click to expand)
```
install -d /nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24/share/ladspa/rdf
install -m 644 caps.rdf /nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24/share/ladspa/rdf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24
shrinking /nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24/lib/ladspa/caps.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24/lib
patching script interpreter paths in /nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24
checking for references to /build in /nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24...
/nix/store/kchbljw30dcq9ixn7clf2hpkkfirg7gn-caps-0.9.24
```
