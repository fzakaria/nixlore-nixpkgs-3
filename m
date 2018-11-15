From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: init at 0.10.2
Date: Thu, 15 Nov 2018 02:10:11 +0000
Message-ID: <50191.c438889900@nixpkgs.nixlore.dev>
In-Reply-To: <50191@nixpkgs.nixlore.dev>
References: <50191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50191#issuecomment-438889900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50191&attempt_id=614ba681-b7ca-49ff-8412-2be33851113f)

Attempted: fusuma

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yqphkpvgw9hrlbv32i3y8v36kl5swhs9-ruby2.5.3-fusuma-0.10.2
patching script interpreter paths in /nix/store/yqphkpvgw9hrlbv32i3y8v36kl5swhs9-ruby2.5.3-fusuma-0.10.2
/nix/store/yqphkpvgw9hrlbv32i3y8v36kl5swhs9-ruby2.5.3-fusuma-0.10.2/lib/ruby/gems/2.5.0/gems/fusuma-0.10.2/exe/fusuma: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/bin/ruby"
/nix/store/yqphkpvgw9hrlbv32i3y8v36kl5swhs9-ruby2.5.3-fusuma-0.10.2/lib/ruby/gems/2.5.0/gems/fusuma-0.10.2/bin/setup: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/yqphkpvgw9hrlbv32i3y8v36kl5swhs9-ruby2.5.3-fusuma-0.10.2/lib/ruby/gems/2.5.0/gems/fusuma-0.10.2/bin/console: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/bin/ruby"
checking for references to /build in /nix/store/yqphkpvgw9hrlbv32i3y8v36kl5swhs9-ruby2.5.3-fusuma-0.10.2...
building '/nix/store/b83z495ydmdcwvcdx3x7xlzvcran5fjr-fusuma-0.10.2.drv'...
created 9 symlinks in user environment
building '/nix/store/3y0cs5628fk06fcdhb0s32xw2q2vjzir-fusuma-0.10.2.drv'...
/nix/store/9pf124lhvd10iipgrd1s8dfg903xly5v-fusuma-0.10.2
```
