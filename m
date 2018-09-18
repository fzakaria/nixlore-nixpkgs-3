From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop-portal: add python3
Date: Tue, 18 Sep 2018 18:19:34 +0000
Message-ID: <46849.c422496214@nixpkgs.nixlore.dev>
In-Reply-To: <46849@nixpkgs.nixlore.dev>
References: <46849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46849#issuecomment-422496214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46849&attempt_id=7315a7b2-6316-4d9e-91b5-bd70a988d496)

Attempted: lollypop-portal

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/nd9rf780i37zjvnn47i7lknnn0f4pndz-lollypop-portal-0.9.7/libexec/lollypop-portal
shrinking RPATHs of ELF executables and libraries in /nix/store/nd9rf780i37zjvnn47i7lknnn0f4pndz-lollypop-portal-0.9.7
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nd9rf780i37zjvnn47i7lknnn0f4pndz-lollypop-portal-0.9.7/libexec
patching script interpreter paths in /nix/store/nd9rf780i37zjvnn47i7lknnn0f4pndz-lollypop-portal-0.9.7
/nix/store/nd9rf780i37zjvnn47i7lknnn0f4pndz-lollypop-portal-0.9.7/libexec/.lollypop-portal-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/nd9rf780i37zjvnn47i7lknnn0f4pndz-lollypop-portal-0.9.7...
/nix/store/nd9rf780i37zjvnn47i7lknnn0f4pndz-lollypop-portal-0.9.7
```
