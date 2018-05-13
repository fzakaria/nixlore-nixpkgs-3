From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] graylog: 2.4.3 -> 2.4.4
Date: Sun, 13 May 2018 18:28:20 +0000
Message-ID: <40450.c388646369@nixpkgs.nixlore.dev>
In-Reply-To: <40450@nixpkgs.nixlore.dev>
References: <40450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40450#issuecomment-388646369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40450&attempt_id=e7b8312e-097d-4a2c-bcd4-3ccb6ed2a990)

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
patching script interpreter paths in /nix/store/hvhn2s6glb2mb5klqrb8yj5bbbf2rhii-graylog-2.4.4
/nix/store/hvhn2s6glb2mb5klqrb8yj5bbbf2rhii-graylog-2.4.4/bin/.graylogctl-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i2wr98av5x68cif4z9zzkq37i5ji74dq-bash-4.4-p12/bin/bash"
/nix/store/hvhn2s6glb2mb5klqrb8yj5bbbf2rhii-graylog-2.4.4
```
