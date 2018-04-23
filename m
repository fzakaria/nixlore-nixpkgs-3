From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 11:54:01 +0000
Message-ID: <39336.c383548830@nixpkgs.nixlore.dev>
In-Reply-To: <39336@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#issuecomment-383548830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39336&attempt_id=88397ce3-3399-4b91-aabb-627eb659d14b)

Attempted: osquery

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2
shrinking /nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2/bin/osqueryd
shrinking /nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2/bin/osqueryi
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2/bin
patching script interpreter paths in /nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2
/nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2/etc/init.d/osqueryd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2...
/nix/store/icbip8m9wsmwh05dgszm5wr0yg4q1j9x-osquery-3.2.2
```
