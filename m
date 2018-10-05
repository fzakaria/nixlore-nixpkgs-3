From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.28.1 -> 0.28.2
Date: Fri, 05 Oct 2018 23:24:56 +0000
Message-ID: <47944.c427524088@nixpkgs.nixlore.dev>
In-Reply-To: <47944@nixpkgs.nixlore.dev>
References: <47944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47944#issuecomment-427524088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47944&attempt_id=483844e1-6f41-46be-8259-6cb6a50f9349)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yqf98xi2xrc6a2fzgx0k479x5bm5n75j-ruby2.5.1-solargraph-0.28.2
patching script interpreter paths in /nix/store/yqf98xi2xrc6a2fzgx0k479x5bm5n75j-ruby2.5.1-solargraph-0.28.2
/nix/store/yqf98xi2xrc6a2fzgx0k479x5bm5n75j-ruby2.5.1-solargraph-0.28.2/lib/ruby/gems/2.5.0/gems/solargraph-0.28.2/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wyqsn3wf4r7kf3z4s4fri831r2bgsxyp-ruby-2.5.1/bin/ruby"
/nix/store/yqf98xi2xrc6a2fzgx0k479x5bm5n75j-ruby2.5.1-solargraph-0.28.2/lib/ruby/gems/2.5.0/gems/solargraph-0.28.2/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wyqsn3wf4r7kf3z4s4fri831r2bgsxyp-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/yqf98xi2xrc6a2fzgx0k479x5bm5n75j-ruby2.5.1-solargraph-0.28.2...
building '/nix/store/9xvbad5az4284yzarp2g134c3i2kvv3n-solargraph-0.28.2.drv'...
created 83 symlinks in user environment
building '/nix/store/25b3nwyx89h5c9y29b3bjbw9z6izgh3s-solargraph-0.28.2.drv'...
/nix/store/9ah3vcnizl8vj8pb45x4dd3hrpbzrqyn-solargraph-0.28.2
```
