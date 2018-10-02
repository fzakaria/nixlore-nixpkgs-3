From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshint: depend on phantomjs2
Date: Tue, 02 Oct 2018 17:22:45 +0000
Message-ID: <47666.c426358993@nixpkgs.nixlore.dev>
In-Reply-To: <47666@nixpkgs.nixlore.dev>
References: <47666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47666#issuecomment-426358993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47666&attempt_id=807a1717-e330-4c4f-8a58-424a27d8a026)

Attempted: nodePackages.jshint

Partial log (click to expand)
```
tweetnacl@0.14.5 /nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/tweetnacl
ecc-jsbn@0.1.2 /nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/ecc-jsbn
jsbn@0.1.1 /nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/jsbn
up to date in 0.627s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6
patching script interpreter paths in /nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6
/nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6/lib/node_modules/jshint/node_modules/strip-json-comments/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/hshlb7ysskab4pa0vqabz50kv9mc1cjd-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6...
/nix/store/dksvgx3pskwlcaz7dcp4jn7nz1g49gva-node-jshint-2.9.6
```
