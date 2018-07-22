From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Sun, 22 Jul 2018 20:00:09 +0000
Message-ID: <43980.c406892526@nixpkgs.nixlore.dev>
In-Reply-To: <43980@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#issuecomment-406892526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43980&attempt_id=40d4ab76-8ca7-4a57-9a6b-c3d0f23592ed)

Attempted: skalibs, execline, s6-portable-utils, s6-dns, s6-networking, s6

The following builds were skipped because they don't evaluate on x86_64-darwin: s6-linux-utils, s6-rc

Partial log (click to expand)
```
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/v7v9bcc56d3p88xy3hqsplfx5g2i3fn8-s6-networking-2.3.0.2-doc
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6iqybg76yjyfkx82dfg1cx7p92lv4afv-s6-networking-2.3.0.2
/nix/store/nk86wn5q1gbmmk32192jp611pxxh0c9p-skalibs-2.6.0.1-lib
/nix/store/c4pfzlmxh8m3g7vvrsrv9lc5kq2jr0xs-execline-2.3.0.3-bin
/nix/store/rpnw31grdx7749zy6l2098llrl2ah5v7-s6-portable-utils-2.2.1.1-bin
/nix/store/3mckxsdvwj8ywpsxqd08670blwgrr1qn-s6-dns-2.2.0.1-bin
/nix/store/d38ygij7r87x3wympffa1dhgndw1yrr5-s6-networking-2.3.0.2-bin
/nix/store/as2j83cyjzjcxsb1sbl3sciifipjfnb1-s6-2.6.1.1
```
