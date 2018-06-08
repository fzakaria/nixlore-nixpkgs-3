From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 2.4.4 -> 2.4.5
Date: Fri, 08 Jun 2018 13:43:43 +0000
Message-ID: <41686.c395764823@nixpkgs.nixlore.dev>
In-Reply-To: <41686@nixpkgs.nixlore.dev>
References: <41686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41686#issuecomment-395764823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41686&attempt_id=f3e88504-33f6-49c4-8519-cd60f1260829)

Attempted: graylog

Partial log (click to expand)
```
source root is graylog-2.4.5
setting SOURCE_DATE_EPOCH to timestamp 1527513206 of file graylog-2.4.5/plugin/graylog-plugin-threatintel-2.4.5.jar
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/drk12bibsybk683slwdpknmdds1adq47-graylog-2.4.5
/nix/store/drk12bibsybk683slwdpknmdds1adq47-graylog-2.4.5/bin/.graylogctl-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/drk12bibsybk683slwdpknmdds1adq47-graylog-2.4.5
```
