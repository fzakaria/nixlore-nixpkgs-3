From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.27.1 -> 0.28.1
Date: Sun, 23 Sep 2018 19:10:37 +0000
Message-ID: <47242.c423840094@nixpkgs.nixlore.dev>
In-Reply-To: <47242@nixpkgs.nixlore.dev>
References: <47242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47242#issuecomment-423840094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47242&attempt_id=0f27f67d-b4ac-4c65-be19-96f2c14a24a9)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p4pxifgsl5wqr5jmixgsvv7d75mkmakz-ruby2.5.1-solargraph-0.28.1
patching script interpreter paths in /nix/store/p4pxifgsl5wqr5jmixgsvv7d75mkmakz-ruby2.5.1-solargraph-0.28.1
/nix/store/p4pxifgsl5wqr5jmixgsvv7d75mkmakz-ruby2.5.1-solargraph-0.28.1/lib/ruby/gems/2.5.0/gems/solargraph-0.28.1/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/w2qgcck5ams1h0d5ydmaz8yfq4c1az87-ruby-2.5.1/bin/ruby"
/nix/store/p4pxifgsl5wqr5jmixgsvv7d75mkmakz-ruby2.5.1-solargraph-0.28.1/lib/ruby/gems/2.5.0/gems/solargraph-0.28.1/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/w2qgcck5ams1h0d5ydmaz8yfq4c1az87-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/p4pxifgsl5wqr5jmixgsvv7d75mkmakz-ruby2.5.1-solargraph-0.28.1...
building '/nix/store/4s3a4bvpyfviv67idn7c7qym1gmpjhn2-solargraph-0.28.1.drv'...
created 83 symlinks in user environment
building '/nix/store/zagkzn5rgaraksy2isdy0r9hh8k43zj1-solargraph-0.28.1.drv'...
/nix/store/7vmkh3m3lisp2c469gpl7j7ma3y2s4bj-solargraph-0.28.1
```
