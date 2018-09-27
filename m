From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse-platform, eclipse-sdk: 4.8 -> 4.9
Date: Thu, 27 Sep 2018 18:10:58 +0000
Message-ID: <47434.c425190768@nixpkgs.nixlore.dev>
In-Reply-To: <47434@nixpkgs.nixlore.dev>
References: <47434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47434#issuecomment-425190768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47434&attempt_id=8a49430c-fc8f-428a-b7b4-8f8ae398547a)

Attempted: eclipses.plugins.jdt

The following builds were skipped because they don't evaluate on aarch64-linux: list, eclipses.eclipse-platform, eclipses.eclipse-sdk

Partial log (click to expand)
```
'org.junit.platform.suite.api_1.1.0.v20180327-1502.jar' -> '/nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9/eclipse/dropins/jdt-4.9/plugins/org.junit.platform.suite.api_1.1.0.v20180327-1502.jar'
'org.junit.vintage.engine_5.1.0.v20180327-1502.jar' -> '/nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9/eclipse/dropins/jdt-4.9/plugins/org.junit.vintage.engine_5.1.0.v20180327-1502.jar'
'org.junit_4.12.0.v201504281640.jar' -> '/nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9/eclipse/dropins/jdt-4.9/plugins/org.junit_4.12.0.v201504281640.jar'
'org.opentest4j_1.0.0.v20180327-1502.jar' -> '/nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9/eclipse/dropins/jdt-4.9/plugins/org.opentest4j_1.0.0.v20180327-1502.jar'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9
checking for references to /build in /nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9...
/nix/store/ixypi9cvm2n0xa043faklgmbsgbvapap-eclipse-plugin-jdt-4.9
```
