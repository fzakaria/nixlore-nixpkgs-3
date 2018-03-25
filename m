From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_8_x.re-natal: init at 0.8.2
Date: Sun, 25 Mar 2018 09:39:54 +0000
Message-ID: <37701.c375957518@nixpkgs.nixlore.dev>
In-Reply-To: <37701@nixpkgs.nixlore.dev>
References: <37701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37701#issuecomment-375957518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37701&attempt_id=944afb5b-56ab-4cc4-b5f5-445e2d5a5578)

Attempted: nodePackages_8_x.re-natal

Partial log (click to expand)
```
uglify-js@2.8.29 /nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/uglify-js
source-map@0.5.7 /nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/uglify-js/node_modules/source-map
removed 1 package in 2.644s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2
patching script interpreter paths in /nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2
/nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/atob/bin/atob.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
/nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
checking for references to /build in /nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2...
/nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2
```
