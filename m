From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: 0.21.1 -> 0.22.0
Date: Sat, 09 Jun 2018 11:36:16 +0000
Message-ID: <41743.c395962318@nixpkgs.nixlore.dev>
In-Reply-To: <41743@nixpkgs.nixlore.dev>
References: <41743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41743#issuecomment-395962318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41743&attempt_id=de90ea27-8c63-4c54-95dc-88e4b986d9a7)

Attempted: solargraph

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x5x81p5h0mnndbp29im2r3rir3645y85-ruby2.4.4-solargraph-0.22.0
patching script interpreter paths in /nix/store/x5x81p5h0mnndbp29im2r3rir3645y85-ruby2.4.4-solargraph-0.22.0
/nix/store/x5x81p5h0mnndbp29im2r3rir3645y85-ruby2.4.4-solargraph-0.22.0/lib/ruby/gems/2.4.0/gems/solargraph-0.22.0/bin/solargraph: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
/nix/store/x5x81p5h0mnndbp29im2r3rir3645y85-ruby2.4.4-solargraph-0.22.0/lib/ruby/gems/2.4.0/gems/solargraph-0.22.0/bin/solargraph-runtime: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/x5x81p5h0mnndbp29im2r3rir3645y85-ruby2.4.4-solargraph-0.22.0...
building '/nix/store/4ijrxh3ryx7h4sw80mh2a86ji14368sd-solargraph-0.22.0.drv'...
created 83 symlinks in user environment
building '/nix/store/l5my3cnfd7bgz5anihmn1hc8zhm0w6ki-solargraph-0.22.0.drv'...
/nix/store/g7i2n54m6p6m6bv34q0wq76vk06449qp-solargraph-0.22.0
```
