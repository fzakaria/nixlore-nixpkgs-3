From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cli: init at 2.16.5
Date: Fri, 03 Aug 2018 15:12:44 +0000
Message-ID: <44353.c410284566@nixpkgs.nixlore.dev>
In-Reply-To: <44353@nixpkgs.nixlore.dev>
References: <44353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44353#issuecomment-410284566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44353&attempt_id=f861c5cc-430a-468e-96c7-70af475435da)

Attempted: nodePackages.graphql-cli

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5
patching script interpreter paths in /nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5
/nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5/lib/node_modules/graphql-cli/node_modules/z-schema/bin/z-schema: interpreter directive changed from "/usr/bin/env node" to "/nix/store/as6nqxp6iyky12yfkwfjc5iwcqycz00z-nodejs-6.14.3/bin/node"
/nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5/lib/node_modules/graphql-cli/node_modules/npm-path/bin/npm-path: interpreter directive changed from "/usr/bin/env node" to "/nix/store/as6nqxp6iyky12yfkwfjc5iwcqycz00z-nodejs-6.14.3/bin/node"
/nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5/lib/node_modules/graphql-cli/node_modules/mime/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/as6nqxp6iyky12yfkwfjc5iwcqycz00z-nodejs-6.14.3/bin/node"
/nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5/lib/node_modules/graphql-cli/node_modules/graphql-schema-linter/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/as6nqxp6iyky12yfkwfjc5iwcqycz00z-nodejs-6.14.3/bin/node"
/nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5/lib/node_modules/graphql-cli/node_modules/apollo-codegen/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/as6nqxp6iyky12yfkwfjc5iwcqycz00z-nodejs-6.14.3/bin/node"
/nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5/lib/node_modules/graphql-cli/dist/bin.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/as6nqxp6iyky12yfkwfjc5iwcqycz00z-nodejs-6.14.3/bin/node"
checking for references to /build in /nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5...
/nix/store/756zh5n105lkhgbaxk9jw12iijh3bmcp-node-graphql-cli-2.16.5
```
