From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_8_x.swagger: init at 0.7.5
Date: Sat, 24 Mar 2018 20:02:58 +0000
Message-ID: <37727.c375920950@nixpkgs.nixlore.dev>
In-Reply-To: <37727@nixpkgs.nixlore.dev>
References: <37727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37727#issuecomment-375920950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37727&attempt_id=7a192270-6117-4f48-9894-0580e51e0481)

Attempted: nodePackages_8_x.swagger

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
/nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/esprima/bin/esparse.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
/nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/z-schema/bin/z-schema: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
/nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/atob/bin/atob.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
/nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/mime/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7nvanx63589pmh40bzz7yiiwms0fn0ja-nodejs-8.10.0/bin/node"
checking for references to /build in /nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5...
/nix/store/9byyx6knd6r44il72a62fnjc5y43k6dg-node-swagger-0.7.5
```
