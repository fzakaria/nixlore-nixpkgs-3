From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.4 -> 4.7.5
Date: Thu, 08 Mar 2018 16:36:47 +0000
Message-ID: <36479.c371543659@nixpkgs.nixlore.dev>
In-Reply-To: <36479@nixpkgs.nixlore.dev>
References: <36479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36479#issuecomment-371543659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36479&attempt_id=3a8052ed-4452-432a-ad13-dc4362f48543)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2vm5r0yag53rncd6i31pd208wh1rcv79-samba-4.7.5-dev/lib 
patching script interpreter paths in /nix/store/2vm5r0yag53rncd6i31pd208wh1rcv79-samba-4.7.5-dev
checking for references to /tmp/nix-build-samba-4.7.5.drv-0 in /nix/store/2vm5r0yag53rncd6i31pd208wh1rcv79-samba-4.7.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lja7197rd29ss2mi05fkz51x66lxslnk-samba-4.7.5-man
gzipping man pages under /nix/store/lja7197rd29ss2mi05fkz51x66lxslnk-samba-4.7.5-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lja7197rd29ss2mi05fkz51x66lxslnk-samba-4.7.5-man
checking for references to /tmp/nix-build-samba-4.7.5.drv-0 in /nix/store/lja7197rd29ss2mi05fkz51x66lxslnk-samba-4.7.5-man...
/nix/store/sd5259rmawhis9d5sf0cqwfy1yinbjjv-samba-4.7.5
```
