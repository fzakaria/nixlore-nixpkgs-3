From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puppet-lint: init at 2.3.6
Date: Sun, 19 Aug 2018 09:54:10 +0000
Message-ID: <44977.c414116633@nixpkgs.nixlore.dev>
In-Reply-To: <44977@nixpkgs.nixlore.dev>
References: <44977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44977#issuecomment-414116633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44977&attempt_id=9dfa642b-b8ec-4480-9c2c-ab0f38aa4cda)

Attempted: puppet-lint

Partial log (click to expand)
```
  Gem home: /nix/store/fjzkjhikfpka2isbhyjpkp3axh0548q1-ruby2.4.4-puppet-lint-2.3.6/lib/ruby/gems/2.4.0
Successfully installed puppet-lint-2.3.6
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/fjzkjhikfpka2isbhyjpkp3axh0548q1-ruby2.4.4-puppet-lint-2.3.6
/nix/store/fjzkjhikfpka2isbhyjpkp3axh0548q1-ruby2.4.4-puppet-lint-2.3.6/lib/ruby/gems/2.4.0/gems/puppet-lint-2.3.6/bin/puppet-lint: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/z9ihr7pz5h5136ald59msmvqc79h39d6-ruby-2.4.4/bin/ruby"
building '/nix/store/gik4pwijipxklzzn33h0nm2r9swzw89r-puppet-lint-2.3.6.drv'...
created 9 symlinks in user environment
building '/nix/store/9z256fzkcgk55j4zd618m95adzs8v87z-puppet-lint-2.3.6.drv'...
/nix/store/7cf4vd88hwjzcd6mirmkn58hyjnjrb7i-puppet-lint-2.3.6
```
