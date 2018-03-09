From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yate: patch shebangs in configure
Date: Fri, 09 Mar 2018 14:17:59 +0000
Message-ID: <36651.c371824261@nixpkgs.nixlore.dev>
In-Reply-To: <36651@nixpkgs.nixlore.dev>
References: <36651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36651#issuecomment-371824261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36651&attempt_id=b94495fa-c920-48bc-a853-a0af28e73c6d)

Partial log (click to expand)
```
shrinking /nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1/lib/libyatejabber.so.5.4.2
shrinking /nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1/lib/libyatesig.so.5.4.2
gzipping man pages under /nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1/lib  /nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1/bin 
patching script interpreter paths in /nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1
/nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1/share/yate/scripts/echo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1/bin/yate-config: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-yate-5.4.2-1.drv-0 in /nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1...
/nix/store/jn7nhyw0r1isn5whw518ba4gyvvaz5w2-yate-5.4.2-1
```
