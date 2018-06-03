From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] schema2ldif: Init at 1.3
Date: Sun, 03 Jun 2018 20:05:55 +0000
Message-ID: <41424.c394187597@nixpkgs.nixlore.dev>
In-Reply-To: <41424@nixpkgs.nixlore.dev>
References: <41424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41424#issuecomment-394187597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41424&attempt_id=b892903b-9a12-46e0-a741-f2f070a81606)

Attempted: schema2ldif

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/1fy601id2lmy6hv8jirgipkcf0s5jkr1-schema2ldif-1.3/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1fy601id2lmy6hv8jirgipkcf0s5jkr1-schema2ldif-1.3/bin
patching script interpreter paths in /nix/store/1fy601id2lmy6hv8jirgipkcf0s5jkr1-schema2ldif-1.3
/nix/store/1fy601id2lmy6hv8jirgipkcf0s5jkr1-schema2ldif-1.3/bin/.schema2ldif-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zhg6b797gc7iqaimph1lvw971npmcx8m-perl-5.24.3/bin/perl"
/nix/store/1fy601id2lmy6hv8jirgipkcf0s5jkr1-schema2ldif-1.3/bin/ldap-schema-manager: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zhg6b797gc7iqaimph1lvw971npmcx8m-perl-5.24.3/bin/perl"
/nix/store/1fy601id2lmy6hv8jirgipkcf0s5jkr1-schema2ldif-1.3
```
