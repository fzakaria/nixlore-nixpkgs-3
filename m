From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.6.4 -> 1.6.5
Date: Wed, 23 May 2018 16:01:14 +0000
Message-ID: <40998.c391402075@nixpkgs.nixlore.dev>
In-Reply-To: <40998@nixpkgs.nixlore.dev>
References: <40998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40998#issuecomment-391402075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40998&attempt_id=66c2fa18-248d-4d1a-a87f-dde9764b0f4a)

Attempted: elixir

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5
gzipping man pages under /nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5/lib  /nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5/bin
patching script interpreter paths in /nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5
/nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5...
/nix/store/f6lp7mycfgj9dvb5aqbac9z6i9lwc5jw-elixir-1.6.5
```
