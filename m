From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog: 2.4.3 -> 2.4.4
Date: Mon, 07 May 2018 19:19:29 +0000
Message-ID: <40133.c387173670@nixpkgs.nixlore.dev>
In-Reply-To: <40133@nixpkgs.nixlore.dev>
References: <40133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40133#issuecomment-387173670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40133&attempt_id=cfcda0f5-d640-47b0-adc8-426df2ff52b0)

Attempted: graylog

Partial log (click to expand)
```
source root is graylog-2.4.4
setting SOURCE_DATE_EPOCH to timestamp 1525264957 of file graylog-2.4.4/plugin/graylog-plugin-threatintel-2.4.4.jar
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/jrgvwg5an63b5zss924rcvndixvcf9vf-graylog-2.4.4
/nix/store/jrgvwg5an63b5zss924rcvndixvcf9vf-graylog-2.4.4/bin/graylogctl: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/jrgvwg5an63b5zss924rcvndixvcf9vf-graylog-2.4.4
```
