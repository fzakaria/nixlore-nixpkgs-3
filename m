From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.1 -> 0.11.2
Date: Fri, 30 Mar 2018 18:35:20 +0000
Message-ID: <38128.c377591961@nixpkgs.nixlore.dev>
In-Reply-To: <38128@nixpkgs.nixlore.dev>
References: <38128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38128#issuecomment-377591961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38128&attempt_id=5f7430ae-71f9-40ae-9ae9-b1820cfe8732)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fnkiwxyd0ds0jknv9p25y0kiqmh6pacg-fwupd-1.0.5-man
gzipping man pages under /nix/store/fnkiwxyd0ds0jknv9p25y0kiqmh6pacg-fwupd-1.0.5-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/fnkiwxyd0ds0jknv9p25y0kiqmh6pacg-fwupd-1.0.5-man
checking for references to /build in /nix/store/fnkiwxyd0ds0jknv9p25y0kiqmh6pacg-fwupd-1.0.5-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/w4rr8ii3sv4hvc09919zwjcd8vskvxb4-fwupd-1.0.5-installedTests
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/w4rr8ii3sv4hvc09919zwjcd8vskvxb4-fwupd-1.0.5-installedTests
checking for references to /build in /nix/store/w4rr8ii3sv4hvc09919zwjcd8vskvxb4-fwupd-1.0.5-installedTests...
/nix/store/02cbqp5q6v8vayji4kp3xh899mdb6nmp-fwupd-1.0.5
```
