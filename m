From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doing: init at 1.0.10pre
Date: Thu, 02 Aug 2018 13:23:22 +0000
Message-ID: <44034.c409924389@nixpkgs.nixlore.dev>
In-Reply-To: <44034@nixpkgs.nixlore.dev>
References: <44034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44034#issuecomment-409924389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44034&attempt_id=20bfb250-412a-4fb0-ab55-6def2f081238)

Attempted: doing

Partial log (click to expand)
```
  Gem home: /nix/store/1k9b5wbnfgg7nz50hd01yxicijsm4929-ruby2.4.4-doing-1.0.10pre/lib/ruby/gems/2.4.0
Successfully installed doing-1.0.10pre
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/1k9b5wbnfgg7nz50hd01yxicijsm4929-ruby2.4.4-doing-1.0.10pre
/nix/store/1k9b5wbnfgg7nz50hd01yxicijsm4929-ruby2.4.4-doing-1.0.10pre/lib/ruby/gems/2.4.0/gems/doing-1.0.10pre/bin/doing: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kgpda4f3mff0m5n5a6c417zxvizd7l1p-ruby-2.4.4/bin/ruby"
/nix/store/1k9b5wbnfgg7nz50hd01yxicijsm4929-ruby2.4.4-doing-1.0.10pre/lib/ruby/gems/2.4.0/gems/doing-1.0.10pre/lib/doing/wwid.rb: interpreter directive changed from "/usr/bin/ruby" to "/nix/store/kgpda4f3mff0m5n5a6c417zxvizd7l1p-ruby-2.4.4/bin/ruby"
building '/nix/store/9jz80y5k163k22jlns2006q227h6zmvm-doing-1.0.10pre.drv'...
created 31 symlinks in user environment
/nix/store/s1hiih27s94rkd8j4da86m1qr0kis3cs-doing-1.0.10pre
```
