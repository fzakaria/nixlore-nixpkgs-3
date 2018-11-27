From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundix: 2.3.1 -> 2.4.0
Date: Tue, 27 Nov 2018 21:47:45 +0000
Message-ID: <51146.c442229703@nixpkgs.nixlore.dev>
In-Reply-To: <51146@nixpkgs.nixlore.dev>
References: <51146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51146#issuecomment-442229703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51146&attempt_id=810bc367-b418-446f-9ee3-54ae58352598)

Attempted: bundix

Partial log (click to expand)
```
  Bin dir: /nix/store/jbalpf8nri72b24xspnhpzz4yrr8ai5c-bundix-2.4.0/lib/ruby/gems/2.5.0/bin
  Gem home: /nix/store/jbalpf8nri72b24xspnhpzz4yrr8ai5c-bundix-2.4.0/lib/ruby/gems/2.5.0
Successfully installed bundix-2.4.0
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jbalpf8nri72b24xspnhpzz4yrr8ai5c-bundix-2.4.0
patching script interpreter paths in /nix/store/jbalpf8nri72b24xspnhpzz4yrr8ai5c-bundix-2.4.0
/nix/store/jbalpf8nri72b24xspnhpzz4yrr8ai5c-bundix-2.4.0/lib/ruby/gems/2.5.0/gems/bundix-2.4.0/bin/bundix: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ika1q830fhx778vdrnpbpsz2a4386yl6-ruby-2.5.3/bin/ruby"
checking for references to /build in /nix/store/jbalpf8nri72b24xspnhpzz4yrr8ai5c-bundix-2.4.0...
/nix/store/jbalpf8nri72b24xspnhpzz4yrr8ai5c-bundix-2.4.0
```
