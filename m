From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshint: depend on phantomjs2
Date: Tue, 02 Oct 2018 17:19:44 +0000
Message-ID: <47666.c426357963@nixpkgs.nixlore.dev>
In-Reply-To: <47666@nixpkgs.nixlore.dev>
References: <47666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47666#issuecomment-426357963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47666&attempt_id=805568ad-463a-4840-8dd5-23a0fd52fc90)

Attempted: nodePackages.jshint

Partial log (click to expand)
```
tweetnacl@0.14.5 /nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/tweetnacl
ecc-jsbn@0.1.2 /nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/ecc-jsbn
jsbn@0.1.1 /nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/jsbn
up to date in 1.057s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6
patching script interpreter paths in /nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6
/nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/strip-json-comments/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2r6vcc5n711k1nx912hsxnkn24nydxjb-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6...
/nix/store/lp2angd8c6a0ihwc52hxq7r1r6ivy401-node-jshint-2.9.6
```
