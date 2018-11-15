From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: init at 0.10.2
Date: Thu, 15 Nov 2018 02:10:26 +0000
Message-ID: <50191.c438889952@nixpkgs.nixlore.dev>
In-Reply-To: <50191@nixpkgs.nixlore.dev>
References: <50191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50191#issuecomment-438889952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50191&attempt_id=3131195a-08d3-4b3e-9d57-2c42f0fcccf6)

Attempted: fusuma

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jxkc45y87y9k66zsr8c793i5ahcd2g65-ruby2.5.3-fusuma-0.10.2
patching script interpreter paths in /nix/store/jxkc45y87y9k66zsr8c793i5ahcd2g65-ruby2.5.3-fusuma-0.10.2
/nix/store/jxkc45y87y9k66zsr8c793i5ahcd2g65-ruby2.5.3-fusuma-0.10.2/lib/ruby/gems/2.5.0/gems/fusuma-0.10.2/exe/fusuma: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/bin/ruby"
/nix/store/jxkc45y87y9k66zsr8c793i5ahcd2g65-ruby2.5.3-fusuma-0.10.2/lib/ruby/gems/2.5.0/gems/fusuma-0.10.2/bin/setup: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/jxkc45y87y9k66zsr8c793i5ahcd2g65-ruby2.5.3-fusuma-0.10.2/lib/ruby/gems/2.5.0/gems/fusuma-0.10.2/bin/console: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/bin/ruby"
checking for references to /build in /nix/store/jxkc45y87y9k66zsr8c793i5ahcd2g65-ruby2.5.3-fusuma-0.10.2...
building '/nix/store/fhr6hy46y355rj2v2r94d7kxj0irfy5x-fusuma-0.10.2.drv'...
created 9 symlinks in user environment
building '/nix/store/3cgf9cnm0xymyaw2nfjyc6hj247zy63a-fusuma-0.10.2.drv'...
/nix/store/mjg68q8j7kp2k4hw06lqfjan953iqwhy-fusuma-0.10.2
```
