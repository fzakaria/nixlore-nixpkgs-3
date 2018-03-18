From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdf_rasqal: 0.9.32 -> 0.9.33
Date: Sun, 18 Mar 2018 19:10:34 +0000
Message-ID: <37336.c374035024@nixpkgs.nixlore.dev>
In-Reply-To: <37336@nixpkgs.nixlore.dev>
References: <37336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37336#issuecomment-374035024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37336&attempt_id=b23c253f-ec2a-46a1-a81e-03a0ff0786ed)

Attempted: librdf_rasqal

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33
shrinking /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33/bin/roqet
shrinking /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33/lib/librasqal.so.3.0.0
gzipping man pages under /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33/lib  /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33/bin
patching script interpreter paths in /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33
/nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33/bin/rasqal-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/g22gwl6x47gblsjw1103d9s0db2f8q62-rasqal-0.9.33...
```
