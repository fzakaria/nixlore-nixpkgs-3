From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.22.0 -> 0.23.3
Date: Mon, 09 Jul 2018 09:59:15 +0000
Message-ID: <43247.c403426505@nixpkgs.nixlore.dev>
In-Reply-To: <43247@nixpkgs.nixlore.dev>
References: <43247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43247#issuecomment-403426505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43247&attempt_id=3325595f-de5b-460d-89b8-939efa0addee)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2zanly3hrysyrhvdqfq72rl3718j2pr2-ruby2.4.4-solargraph-0.23.3
patching script interpreter paths in /nix/store/2zanly3hrysyrhvdqfq72rl3718j2pr2-ruby2.4.4-solargraph-0.23.3
/nix/store/2zanly3hrysyrhvdqfq72rl3718j2pr2-ruby2.4.4-solargraph-0.23.3/lib/ruby/gems/2.4.0/gems/solargraph-0.23.3/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ra2wzisr8lkvgkkvlx4sfrd0q9dqn9k5-ruby-2.4.4/bin/ruby"
/nix/store/2zanly3hrysyrhvdqfq72rl3718j2pr2-ruby2.4.4-solargraph-0.23.3/lib/ruby/gems/2.4.0/gems/solargraph-0.23.3/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ra2wzisr8lkvgkkvlx4sfrd0q9dqn9k5-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/2zanly3hrysyrhvdqfq72rl3718j2pr2-ruby2.4.4-solargraph-0.23.3...
building '/nix/store/3vfc2zh7qln2215q8j04rmy4radp38l0-solargraph-0.23.3.drv'...
created 83 symlinks in user environment
building '/nix/store/jphjz2cx11cy29lnxkl2p0p7gkf60nzh-solargraph-0.23.3.drv'...
/nix/store/w9gzyh6fhrqh8sksnzxdfsl44xih24jr-solargraph-0.23.3
```
