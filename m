From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] eclipses: 4.7.3a -> 4.8
Date: Thu, 28 Jun 2018 20:35:09 +0000
Message-ID: <42741.c401164795@nixpkgs.nixlore.dev>
In-Reply-To: <42741@nixpkgs.nixlore.dev>
References: <42741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42741#issuecomment-401164795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42741&attempt_id=5d130217-898b-44b1-a272-5e9ecd57b612)

Attempted: eclipses.plugins.jdt

The following builds were skipped because they don't evaluate on aarch64-linux: eclipses.eclipse-platform, eclipses.eclipse-sdk

Partial log (click to expand)
```
'org.junit.platform.suite.api_1.1.0.v20180327-1502.jar' -> '/nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8/eclipse/dropins/jdt-4.8/plugins/org.junit.platform.suite.api_1.1.0.v20180327-1502.jar'
'org.junit.vintage.engine_5.1.0.v20180327-1502.jar' -> '/nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8/eclipse/dropins/jdt-4.8/plugins/org.junit.vintage.engine_5.1.0.v20180327-1502.jar'
'org.junit_4.12.0.v201504281640.jar' -> '/nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8/eclipse/dropins/jdt-4.8/plugins/org.junit_4.12.0.v201504281640.jar'
'org.opentest4j_1.0.0.v20180327-1502.jar' -> '/nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8/eclipse/dropins/jdt-4.8/plugins/org.opentest4j_1.0.0.v20180327-1502.jar'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8
checking for references to /build in /nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8...
/nix/store/qvi6s3qi89n4dmwwgfg1r4z3hlay7har-eclipse-plugin-jdt-4.8
```
