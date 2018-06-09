From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: compile with libcap
Date: Sat, 09 Jun 2018 23:19:21 +0000
Message-ID: <41755.c396005661@nixpkgs.nixlore.dev>
In-Reply-To: <41755@nixpkgs.nixlore.dev>
References: <41755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41755#issuecomment-396005661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41755&attempt_id=02a96c04-f5ba-430b-b302-e5bd2141b602)

Attempted: bind

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jwh5pdpcd47djxz97qnrp8fcknpqrvi-bind-9.12.1-P2-dnsutils/bin
patching script interpreter paths in /nix/store/6jwh5pdpcd47djxz97qnrp8fcknpqrvi-bind-9.12.1-P2-dnsutils
checking for references to /build in /nix/store/6jwh5pdpcd47djxz97qnrp8fcknpqrvi-bind-9.12.1-P2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/90ak0nq1kkffby12qvsynz0jwxmkkl2i-bind-9.12.1-P2-host
shrinking /nix/store/90ak0nq1kkffby12qvsynz0jwxmkkl2i-bind-9.12.1-P2-host/bin/host
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/90ak0nq1kkffby12qvsynz0jwxmkkl2i-bind-9.12.1-P2-host/bin
patching script interpreter paths in /nix/store/90ak0nq1kkffby12qvsynz0jwxmkkl2i-bind-9.12.1-P2-host
checking for references to /build in /nix/store/90ak0nq1kkffby12qvsynz0jwxmkkl2i-bind-9.12.1-P2-host...
```
