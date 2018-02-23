From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: 1.10.0 -> 1.15.1
Date: Fri, 23 Feb 2018 04:00:07 +0000
Message-ID: <35341.c367903281@nixpkgs.nixlore.dev>
In-Reply-To: <35341@nixpkgs.nixlore.dev>
References: <35341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35341#issuecomment-367903281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35341&attempt_id=8283ebf6-8659-4d36-9378-b20a19917ab8)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x8lnv8kw6fw05f68mg0gfxznnv9wvbpm-ruby2.4.3-timetrap-1.15.1
patching script interpreter paths in /nix/store/x8lnv8kw6fw05f68mg0gfxznnv9wvbpm-ruby2.4.3-timetrap-1.15.1
/nix/store/x8lnv8kw6fw05f68mg0gfxznnv9wvbpm-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/completions/bash/timetrap-autocomplete.bash: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/x8lnv8kw6fw05f68mg0gfxznnv9wvbpm-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/timetrap: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/x8lnv8kw6fw05f68mg0gfxznnv9wvbpm-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/x8lnv8kw6fw05f68mg0gfxznnv9wvbpm-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/dev_t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/x8lnv8kw6fw05f68mg0gfxznnv9wvbpm-ruby2.4.3-timetrap-1.15.1...
building '/nix/store/wfw4iz3vrsbfs2acj4w1ca2dkrcpxdmf-timetrap-1.15.1.drv'...
created 23 symlinks in user environment
/nix/store/lrpivdlarzqs073fizz5j20cq1llk987-timetrap-1.15.1
```
