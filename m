From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Tue, 12 Jun 2018 18:34:18 +0000
Message-ID: <34231.c396690659@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-396690659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34231&attempt_id=cd5bf6e3-9a6f-4ff6-bc02-5966d9fc7fad)

Attempted: python37

Partial log (click to expand)
```
gzipping man pages under /nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4/lib  /nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4/bin
patching script interpreter paths in /nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4
/nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4/bin/python3.7m-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4/lib/python3.7/config-3.7m-x86_64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4/lib/python3.7/config-3.7m-x86_64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ivymxqqgw85l74xrx28lbnmmp7w0ww4w-python3-3.7.0b4...
wrong ELF type
```
