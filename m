From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundix: 2.3.1 -> 2.4.0
Date: Tue, 27 Nov 2018 21:53:43 +0000
Message-ID: <51146.c442231572@nixpkgs.nixlore.dev>
In-Reply-To: <51146@nixpkgs.nixlore.dev>
References: <51146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51146#issuecomment-442231572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51146&attempt_id=8dcd3b73-b13a-4c86-885b-7f15d74690d8)

Attempted: bundix

Partial log (click to expand)
```
  Bin dir: /nix/store/zwwnnp7rhy30wn8bqrl0w7fsrbccgqg1-bundix-2.4.0/lib/ruby/gems/2.5.0/bin
  Gem home: /nix/store/zwwnnp7rhy30wn8bqrl0w7fsrbccgqg1-bundix-2.4.0/lib/ruby/gems/2.5.0
Successfully installed bundix-2.4.0
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zwwnnp7rhy30wn8bqrl0w7fsrbccgqg1-bundix-2.4.0
patching script interpreter paths in /nix/store/zwwnnp7rhy30wn8bqrl0w7fsrbccgqg1-bundix-2.4.0
/nix/store/zwwnnp7rhy30wn8bqrl0w7fsrbccgqg1-bundix-2.4.0/lib/ruby/gems/2.5.0/gems/bundix-2.4.0/bin/bundix: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/caf5a0v9s94j17z3f8db6jjhysdpa0j8-ruby-2.5.3/bin/ruby"
checking for references to /build in /nix/store/zwwnnp7rhy30wn8bqrl0w7fsrbccgqg1-bundix-2.4.0...
/nix/store/zwwnnp7rhy30wn8bqrl0w7fsrbccgqg1-bundix-2.4.0
```
