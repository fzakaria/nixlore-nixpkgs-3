From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cplus: 1.2.0 -> 2.0.2
Date: Thu, 06 Sep 2018 23:55:06 +0000
Message-ID: <46233.c419277725@nixpkgs.nixlore.dev>
In-Reply-To: <46233@nixpkgs.nixlore.dev>
References: <46233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46233#issuecomment-419277725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46233&attempt_id=5d1334dd-9141-448a-9d16-f420519aede7)

Attempted: log4cplus

Partial log (click to expand)
```
make[1]: Leaving directory '/build/log4cplus-2.0.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpspd957nabncxbd7klpn3q4xjg2kn63-log4cplus-2.0.2
shrinking /nix/store/zpspd957nabncxbd7klpn3q4xjg2kn63-log4cplus-2.0.2/lib/liblog4cplusU-2.0.so.3.3.3
shrinking /nix/store/zpspd957nabncxbd7klpn3q4xjg2kn63-log4cplus-2.0.2/lib/liblog4cplus-2.0.so.3.3.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpspd957nabncxbd7klpn3q4xjg2kn63-log4cplus-2.0.2/lib
patching script interpreter paths in /nix/store/zpspd957nabncxbd7klpn3q4xjg2kn63-log4cplus-2.0.2
checking for references to /build in /nix/store/zpspd957nabncxbd7klpn3q4xjg2kn63-log4cplus-2.0.2...
/nix/store/zpspd957nabncxbd7klpn3q4xjg2kn63-log4cplus-2.0.2
```
