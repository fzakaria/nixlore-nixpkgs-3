From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 11.7.4 -> 12.0.1
Date: Wed, 08 Aug 2018 04:43:52 +0000
Message-ID: <44667.c411283373@nixpkgs.nixlore.dev>
In-Reply-To: <44667@nixpkgs.nixlore.dev>
References: <44667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44667#issuecomment-411283373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44667&attempt_id=fd60f7a5-1ca1-48c8-ba7e-dbf881be7402)

Attempted: sysstat

Partial log (click to expand)
```
shrinking /nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1/bin/iostat
shrinking /nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1/bin/pidstat
gzipping man pages under /nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1/lib  /nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1/bin
patching script interpreter paths in /nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1
/nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1...
/nix/store/5rzjncdgs6yi14v28rbq68q0dbyl2z1g-sysstat-12.0.1
```
