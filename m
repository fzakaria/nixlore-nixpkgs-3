From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.25.1 -> 0.27.1
Date: Sun, 16 Sep 2018 09:06:46 +0000
Message-ID: <46733.c421728325@nixpkgs.nixlore.dev>
In-Reply-To: <46733@nixpkgs.nixlore.dev>
References: <46733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46733#issuecomment-421728325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46733&attempt_id=68ce8e4f-d9c6-4a90-be80-91087df9c284)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kxjxn8911rgk6lx8nww32kzw2p65ndna-ruby2.5.1-solargraph-0.27.1
patching script interpreter paths in /nix/store/kxjxn8911rgk6lx8nww32kzw2p65ndna-ruby2.5.1-solargraph-0.27.1
/nix/store/kxjxn8911rgk6lx8nww32kzw2p65ndna-ruby2.5.1-solargraph-0.27.1/lib/ruby/gems/2.5.0/gems/solargraph-0.27.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/mci094h7wl3iwj2qcrhm86nf94j4dcgw-ruby-2.5.1/bin/ruby"
/nix/store/kxjxn8911rgk6lx8nww32kzw2p65ndna-ruby2.5.1-solargraph-0.27.1/lib/ruby/gems/2.5.0/gems/solargraph-0.27.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/mci094h7wl3iwj2qcrhm86nf94j4dcgw-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/kxjxn8911rgk6lx8nww32kzw2p65ndna-ruby2.5.1-solargraph-0.27.1...
building '/nix/store/x54nhibwynz9nka60ggzhr3skm6s5gr9-solargraph-0.27.1.drv'...
created 83 symlinks in user environment
building '/nix/store/xg325jl43jnj9y78vyl33vdbpnwis2iq-solargraph-0.27.1.drv'...
/nix/store/qyvva123y2khaaiakdnl7820ibaa7qj6-solargraph-0.27.1
```
