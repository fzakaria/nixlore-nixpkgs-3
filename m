From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Wed, 07 Mar 2018 09:47:53 +0000
Message-ID: <36409.c371083140@nixpkgs.nixlore.dev>
In-Reply-To: <36409@nixpkgs.nixlore.dev>
References: <36409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36409#issuecomment-371083140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36409&attempt_id=a851b21c-72ac-4392-b8ae-b5fb66a9d253)

Partial log (click to expand)
```
/nix/store/6hghsdk4v6118j9vlyq9l5157j3df9qv-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/sign.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/6hghsdk4v6118j9vlyq9l5157j3df9qv-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/roundtrip.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/6hghsdk4v6118j9vlyq9l5157j3df9qv-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/keylist.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/6hghsdk4v6118j9vlyq9l5157j3df9qv-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/genkey.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/6hghsdk4v6118j9vlyq9l5157j3df9qv-ruby2.4.3-gpgme-2.0.13/lib/ruby/gems/2.4.0/gems/gpgme-2.0.13/examples/edit.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/6hghsdk4v6118j9vlyq9l5157j3df9qv-ruby2.4.3-gpgme-2.0.13...
wrong ELF type
cannot build derivation '/nix/store/8n7d6q4v7j3wq0yxjcrw6jh0m51hpgr1-gitlab-env-10.3.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/109ksxsq520vs80hvijvp5hkxqpg7n1z-gitlab-10.3.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/109ksxsq520vs80hvijvp5hkxqpg7n1z-gitlab-10.3.4.drv' failed
```
