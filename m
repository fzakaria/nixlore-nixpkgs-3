From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: remove unsupported versions
Date: Tue, 13 Feb 2018 17:24:17 +0000
Message-ID: <34927.c365339723@nixpkgs.nixlore.dev>
In-Reply-To: <34927@nixpkgs.nixlore.dev>
References: <34927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34927#issuecomment-365339723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34927&attempt_id=644a3262-728d-4bbc-88f6-f87e1698f959)

Partial log (click to expand)
```
RubyGems installed the following executables:
	/nix/store/shymf7w0q5374zir1kzi1fynwai1yj66-ruby-2.4.3/bin/gem

/private/tmp/nix-build-ruby-2.4.3.drv-0/source
post-installation fixup
gzipping man pages under /nix/store/shymf7w0q5374zir1kzi1fynwai1yj66-ruby-2.4.3/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/shymf7w0q5374zir1kzi1fynwai1yj66-ruby-2.4.3/lib  /nix/store/shymf7w0q5374zir1kzi1fynwai1yj66-ruby-2.4.3/bin
patching script interpreter paths in /nix/store/shymf7w0q5374zir1kzi1fynwai1yj66-ruby-2.4.3
/nix/store/shymf7w0q5374zir1kzi1fynwai1yj66-ruby-2.4.3
```
