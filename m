From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 11.4.4 -> 11.5.0
Date: Fri, 23 Nov 2018 19:21:23 +0000
Message-ID: <50962.c441306605@nixpkgs.nixlore.dev>
In-Reply-To: <50962@nixpkgs.nixlore.dev>
References: <50962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50962#issuecomment-441306605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50962&attempt_id=3eb7bb74-6c60-4b01-9fd0-4b7ab03764a9)

Attempted: gitaly, gitlab, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bhd098js59ip3y1g87qk81kqszv8284-gitaly-0.129.0-ruby/lib  /nix/store/9bhd098js59ip3y1g87qk81kqszv8284-gitaly-0.129.0-ruby/bin
patching script interpreter paths in /nix/store/9bhd098js59ip3y1g87qk81kqszv8284-gitaly-0.129.0-ruby
/nix/store/9bhd098js59ip3y1g87qk81kqszv8284-gitaly-0.129.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/30lfkb3jniq3y82273jkvncwn84jhmxd-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/9bhd098js59ip3y1g87qk81kqszv8284-gitaly-0.129.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/30lfkb3jniq3y82273jkvncwn84jhmxd-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/9bhd098js59ip3y1g87qk81kqszv8284-gitaly-0.129.0-ruby...
/nix/store/g22r9c2l8va4dm1jdml0bckwawpyrcrm-gitaly-0.129.0-bin
/nix/store/81zz2zpny35bwlqfyhg9l9cknh76z5lk-gitlab-11.5.0
/nix/store/d9x60nw8f8lp1yl494xi3ql0l2rzfxzz-gitlab-shell-8.4.1
/nix/store/jiblk339963xrakbs50bz624sd5wil2v-gitlab-workhorse-7.1.0
```
