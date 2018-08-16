From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: vendor debian patches
Date: Thu, 16 Aug 2018 01:56:43 +0000
Message-ID: <45097.c413397878@nixpkgs.nixlore.dev>
In-Reply-To: <45097@nixpkgs.nixlore.dev>
References: <45097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45097#issuecomment-413397878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45097&attempt_id=03f4be28-c68e-4bd7-9cae-f0e11b724d38)

Attempted: p7zip

Partial log (click to expand)
```
shrinking /nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02/lib/p7zip/7za
gzipping man pages under /nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02/lib  /nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02/bin
patching script interpreter paths in /nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02
/nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02/bin/7z: interpreter directive changed from " /bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02/bin/7zr: interpreter directive changed from " /bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02/bin/7za: interpreter directive changed from " /bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02...
/nix/store/dq9wy8sjj77hib5m6w9ip38q55f6n8y3-p7zip-16.02
```
