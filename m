From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 0.10.10 -> 0.10.11
Date: Sun, 25 Feb 2018 21:22:00 +0000
Message-ID: <35578.c368345795@nixpkgs.nixlore.dev>
In-Reply-To: <35578@nixpkgs.nixlore.dev>
References: <35578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35578#issuecomment-368345795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35578&attempt_id=d59d775a-473e-444a-b706-3a7916c164fd)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fak10szh33cyf8wf70m9wg4gp23jqzbq-caddy-0.10.11-bin/bin 
patching script interpreter paths in /nix/store/fak10szh33cyf8wf70m9wg4gp23jqzbq-caddy-0.10.11-bin
checking for references to /tmp/nix-build-caddy-0.10.11.drv-0 in /nix/store/fak10szh33cyf8wf70m9wg4gp23jqzbq-caddy-0.10.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/livnxg7j9kpy94a3m4v68cr413fjdwbw-caddy-0.10.11
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/livnxg7j9kpy94a3m4v68cr413fjdwbw-caddy-0.10.11
/nix/store/livnxg7j9kpy94a3m4v68cr413fjdwbw-caddy-0.10.11/share/go/src/github.com/mholt/caddy/dist/init/freebsd/caddy: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-caddy-0.10.11.drv-0 in /nix/store/livnxg7j9kpy94a3m4v68cr413fjdwbw-caddy-0.10.11...
/nix/store/fak10szh33cyf8wf70m9wg4gp23jqzbq-caddy-0.10.11-bin
```
