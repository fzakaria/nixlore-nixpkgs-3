From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] gollum, jekyll (security backports)
Date: Thu, 04 Oct 2018 19:36:58 +0000
Message-ID: <47884.c427143398@nixpkgs.nixlore.dev>
In-Reply-To: <47884@nixpkgs.nixlore.dev>
References: <47884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47884#issuecomment-427143398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47884&attempt_id=902fc8d8-be21-45d6-a489-c580f05a190b)

Attempted: gollum, jekyll

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vbh9khakhvcp7fx4sp9xklqbh6k48bjs-ruby2.5.1-gollum-4.1.4
/nix/store/vbh9khakhvcp7fx4sp9xklqbh6k48bjs-ruby2.5.1-gollum-4.1.4/lib/ruby/gems/2.5.0/gems/gollum-4.1.4/bin/gollum: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/2nkqyb0i9i4wk8zwdfc0asd5n2qbnfnh-ruby-2.5.1/bin/ruby"
/nix/store/vbh9khakhvcp7fx4sp9xklqbh6k48bjs-ruby2.5.1-gollum-4.1.4/lib/ruby/gems/2.5.0/gems/gollum-4.1.4/contrib/sysv-debian/init.d/gollum: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
building '/nix/store/5m958nnp2jw0xjw4khc6l8crcqy0m6kr-gollum-4.1.4-gems.drv'...
created 103 symlinks in user environment
building '/nix/store/rcb8gx5jlsc7h5nag3caa1c5bcd3b3ji-gollum-4.1.4.drv'...
installing
/nix/store/1aphwwhzjf04sjd8x2scjdfldz22f2cd-gollum-4.1.4
/nix/store/fnyw8wpvkxgr8f63430w9ca3kw5gzi2p-jekyll-3.8.4
```
