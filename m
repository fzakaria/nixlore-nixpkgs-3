From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: wrap search provider
Date: Fri, 14 Sep 2018 00:25:38 +0000
Message-ID: <46559.c421192682@nixpkgs.nixlore.dev>
In-Reply-To: <46559@nixpkgs.nixlore.dev>
References: <46559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46559#issuecomment-421192682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46559&attempt_id=a3f9dbaf-0cf8-47b8-b203-51274ec2f0d4)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522/bin/lollypop
Wrapping program /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522/lib  /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522/libexec  /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522/bin
patching script interpreter paths in /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522
checking for references to /build in /nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522...
wrapping `/nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522/bin/.lollypop-wrapped'...
wrapping `/nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522/bin/.lollypop-cli-wrapped'...
/nix/store/ks3c8r8j4hak4pbqpmbdmjfd2jjv0wh0-lollypop-0.9.522
```
