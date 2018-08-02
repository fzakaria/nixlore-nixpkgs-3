From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doing: init at 1.0.10pre
Date: Thu, 02 Aug 2018 13:23:21 +0000
Message-ID: <44034.c409924384@nixpkgs.nixlore.dev>
In-Reply-To: <44034@nixpkgs.nixlore.dev>
References: <44034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44034#issuecomment-409924384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44034&attempt_id=1d8b4962-5e92-4e72-bcbc-6d08f88a58ae)

Attempted: doing

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a954aq0pkq16h7mn1bdj6gqy6pw541fg-ruby2.4.4-doing-1.0.10pre
patching script interpreter paths in /nix/store/a954aq0pkq16h7mn1bdj6gqy6pw541fg-ruby2.4.4-doing-1.0.10pre
/nix/store/a954aq0pkq16h7mn1bdj6gqy6pw541fg-ruby2.4.4-doing-1.0.10pre/lib/ruby/gems/2.4.0/gems/doing-1.0.10pre/lib/doing/wwid.rb: interpreter directive changed from "/usr/bin/ruby" to "/nix/store/qzixvnzdq18g3jmc9yb1jk25bc9z8q91-ruby-2.4.4/bin/ruby"
/nix/store/a954aq0pkq16h7mn1bdj6gqy6pw541fg-ruby2.4.4-doing-1.0.10pre/lib/ruby/gems/2.4.0/gems/doing-1.0.10pre/bin/doing: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/qzixvnzdq18g3jmc9yb1jk25bc9z8q91-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/a954aq0pkq16h7mn1bdj6gqy6pw541fg-ruby2.4.4-doing-1.0.10pre...
building '/nix/store/3vd46fcs4dgy9h3pp3cc3dj3vb2zva2z-doing-1.0.10pre.drv'...
created 31 symlinks in user environment
/nix/store/nmjgn9jdkqlkw3l6n3ci38f18d5pjy5h-doing-1.0.10pre
```
