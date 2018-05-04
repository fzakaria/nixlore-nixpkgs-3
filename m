From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcat: 99.9.10 -> 99.9.11
Date: Fri, 04 May 2018 17:59:14 +0000
Message-ID: <39980.c386685453@nixpkgs.nixlore.dev>
In-Reply-To: <39980@nixpkgs.nixlore.dev>
References: <39980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39980#issuecomment-386685453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39980&attempt_id=08d74a9c-11a4-480e-a5a0-a13d8ba3df55)

Attempted: lolcat

Partial log (click to expand)
```
Successfully installed lolcat-99.9.11
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9kd61yx3lgnyw3q435jnfpajwy55g5m4-ruby2.4.3-lolcat-99.9.11
patching script interpreter paths in /nix/store/9kd61yx3lgnyw3q435jnfpajwy55g5m4-ruby2.4.3-lolcat-99.9.11
/nix/store/9kd61yx3lgnyw3q435jnfpajwy55g5m4-ruby2.4.3-lolcat-99.9.11/lib/ruby/gems/2.4.0/gems/lolcat-99.9.11/bin/lolcat: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/bn1g8vrxx1sxkx641xxsdhk8sjbf71rk-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/9kd61yx3lgnyw3q435jnfpajwy55g5m4-ruby2.4.3-lolcat-99.9.11...
building '/nix/store/2kv7n3xkgcypxs1x6wqwwmznbrnx8rmc-lolcat-99.9.11.drv'...
created 19 symlinks in user environment
/nix/store/sw0nch5wmc371r6p3sbzciqahl13y07m-lolcat-99.9.11
```
