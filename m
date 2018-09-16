From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.25.1 -> 0.27.1
Date: Sun, 16 Sep 2018 09:13:29 +0000
Message-ID: <46733.c421729236@nixpkgs.nixlore.dev>
In-Reply-To: <46733@nixpkgs.nixlore.dev>
References: <46733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46733#issuecomment-421729236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46733&attempt_id=e941d4b4-1f11-4a2b-b163-b47ae172479e)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g1846pc8gzywyb6qc03zs7sg84wx1wr4-ruby2.5.1-solargraph-0.27.1
patching script interpreter paths in /nix/store/g1846pc8gzywyb6qc03zs7sg84wx1wr4-ruby2.5.1-solargraph-0.27.1
/nix/store/g1846pc8gzywyb6qc03zs7sg84wx1wr4-ruby2.5.1-solargraph-0.27.1/lib/ruby/gems/2.5.0/gems/solargraph-0.27.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
/nix/store/g1846pc8gzywyb6qc03zs7sg84wx1wr4-ruby2.5.1-solargraph-0.27.1/lib/ruby/gems/2.5.0/gems/solargraph-0.27.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/whp7b9fdn8z4iwn48w8fhlqjdnj1p9pl-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/g1846pc8gzywyb6qc03zs7sg84wx1wr4-ruby2.5.1-solargraph-0.27.1...
building '/nix/store/sal3999y3c2s91scji3qqfw1xdwy621q-solargraph-0.27.1.drv'...
created 83 symlinks in user environment
building '/nix/store/qzm5a4wddamjqbpsgi6h3apl0y7lbjap-solargraph-0.27.1.drv'...
/nix/store/jb88rbqa55ign7b1clv06hhziqwsi6p9-solargraph-0.27.1
```
