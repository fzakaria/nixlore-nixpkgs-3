From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor security backports for 18.03
Date: Thu, 04 Oct 2018 17:22:45 +0000
Message-ID: <47873.c427101481@nixpkgs.nixlore.dev>
In-Reply-To: <47873@nixpkgs.nixlore.dev>
References: <47873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47873#issuecomment-427101481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47873&attempt_id=68d32391-a739-4153-b43d-e72c9b00d8ba)

Attempted: gollum, jekyll

Partial log (click to expand)
```
1 gem installed
checking for references to /build in /nix/store/948cbzxnps28qxanfw40m7g5v1fmaay7-ruby2.4.4-jekyll-sitemap-1.2.0...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ls2x5nn1lq55l1y4fbm1nsf3nrcah1r4-ruby2.4.4-jemoji-0.10.1
patching script interpreter paths in /nix/store/ls2x5nn1lq55l1y4fbm1nsf3nrcah1r4-ruby2.4.4-jemoji-0.10.1
checking for references to /build in /nix/store/ls2x5nn1lq55l1y4fbm1nsf3nrcah1r4-ruby2.4.4-jemoji-0.10.1...
building '/nix/store/i0568mjyir4x8nqkd6j1f9r2xi89yjnp-jekyll-3.7.4.drv'...
created 134 symlinks in user environment
/nix/store/qb5xnn3v8gal37pklb1v7bcvbszcqzg8-gollum-4.1.4
/nix/store/mrwcgw8mdk5h37pnyqbjkg5bph2qkbxk-jekyll-3.7.4
```
