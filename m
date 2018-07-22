From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 2.4.5 -> 2.4.6
Date: Sun, 22 Jul 2018 00:58:16 +0000
Message-ID: <43939.c406833361@nixpkgs.nixlore.dev>
In-Reply-To: <43939@nixpkgs.nixlore.dev>
References: <43939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43939#issuecomment-406833361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43939&attempt_id=d77bbaa2-5cfd-4921-807a-28b0056ae6f6)

Attempted: graylog

Partial log (click to expand)
```
source root is graylog-2.4.6
setting SOURCE_DATE_EPOCH to timestamp 1531756827 of file graylog-2.4.6/plugin/graylog-plugin-threatintel-2.4.6.jar
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/j85p6dv6bp2zdnslca09v16bjh4s0xw7-graylog-2.4.6
/nix/store/j85p6dv6bp2zdnslca09v16bjh4s0xw7-graylog-2.4.6/bin/.graylogctl-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/bash"
/nix/store/j85p6dv6bp2zdnslca09v16bjh4s0xw7-graylog-2.4.6
```
