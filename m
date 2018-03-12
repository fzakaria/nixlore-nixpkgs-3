From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis: add update instructions
Date: Mon, 12 Mar 2018 10:34:28 +0000
Message-ID: <36855.c372263368@nixpkgs.nixlore.dev>
In-Reply-To: <36855@nixpkgs.nixlore.dev>
References: <36855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36855#issuecomment-372263368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36855&attempt_id=c9cdfb82-3743-46a0-8e76-85dac3f7e830)

Attempted: travis

Partial log (click to expand)
```
Successfully installed travis-1.8.8
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hsls37dxkjsq6qav8mcy2fc4qkkbc9lr-ruby2.4.3-travis-1.8.8
patching script interpreter paths in /nix/store/hsls37dxkjsq6qav8mcy2fc4qkkbc9lr-ruby2.4.3-travis-1.8.8
/nix/store/hsls37dxkjsq6qav8mcy2fc4qkkbc9lr-ruby2.4.3-travis-1.8.8/lib/ruby/gems/2.4.0/gems/travis-1.8.8/bin/travis: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
checking for references to /tmp/nix-build-ruby2.4.3-travis-1.8.8.drv-0 in /nix/store/hsls37dxkjsq6qav8mcy2fc4qkkbc9lr-ruby2.4.3-travis-1.8.8...
building path(s) ‘/nix/store/1zfyq25624h7cm61gz9w1rphwvw20wv6-travis-1.8.8’
created 63 symlinks in user environment
/nix/store/1zfyq25624h7cm61gz9w1rphwvw20wv6-travis-1.8.8
```
