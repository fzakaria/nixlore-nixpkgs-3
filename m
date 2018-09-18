From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: Invoke /run/wrappers/bin/sendmail via execvp
Date: Tue, 18 Sep 2018 08:59:50 +0000
Message-ID: <46736.c422313922@nixpkgs.nixlore.dev>
In-Reply-To: <46736@nixpkgs.nixlore.dev>
References: <46736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46736#issuecomment-422313922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46736&attempt_id=754ca268-b72f-494c-a2ea-c3744ada8ca6)

Attempted: mpack

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6/man to /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6
shrinking /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6/bin/mpack
shrinking /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6/bin/munpack
gzipping man pages under /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6/bin
patching script interpreter paths in /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6
checking for references to /build in /nix/store/04jf26m7892sjxndmsk9gdp9lrd5id9l-mpack-1.6...
```
