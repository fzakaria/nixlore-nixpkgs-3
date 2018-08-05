From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.23.3 -> 0.23.6
Date: Sun, 05 Aug 2018 14:17:36 +0000
Message-ID: <44480.c410523177@nixpkgs.nixlore.dev>
In-Reply-To: <44480@nixpkgs.nixlore.dev>
References: <44480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44480#issuecomment-410523177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44480&attempt_id=44ff950f-90e9-478a-9647-4ca62dec4464)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jq3f9y1v2fgdm7gv6k0w0dacpy6vdv1n-ruby2.4.4-solargraph-0.23.6
patching script interpreter paths in /nix/store/jq3f9y1v2fgdm7gv6k0w0dacpy6vdv1n-ruby2.4.4-solargraph-0.23.6
/nix/store/jq3f9y1v2fgdm7gv6k0w0dacpy6vdv1n-ruby2.4.4-solargraph-0.23.6/lib/ruby/gems/2.4.0/gems/solargraph-0.23.6/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/syr8k8mhzi90nmqbz8jsnv0izihrfy6l-ruby-2.4.4/bin/ruby"
/nix/store/jq3f9y1v2fgdm7gv6k0w0dacpy6vdv1n-ruby2.4.4-solargraph-0.23.6/lib/ruby/gems/2.4.0/gems/solargraph-0.23.6/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/syr8k8mhzi90nmqbz8jsnv0izihrfy6l-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/jq3f9y1v2fgdm7gv6k0w0dacpy6vdv1n-ruby2.4.4-solargraph-0.23.6...
building '/nix/store/igwhfg5c7lc0zm9nz9q87phi0inza978-solargraph-0.23.6.drv'...
created 83 symlinks in user environment
building '/nix/store/v893b4qrph1dhn0ysbni8fsyk22lwlrh-solargraph-0.23.6.drv'...
/nix/store/dzz02jcbcdff56klnkpg9mz5cyzfbyap-solargraph-0.23.6
```
