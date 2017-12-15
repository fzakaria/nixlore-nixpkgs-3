From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.8.0 -> 1.9.0.273
Date: Fri, 15 Dec 2017 12:38:12 +0000
Message-ID: <32700.r83796930@nixpkgs.nixlore.dev>
In-Reply-To: <32700@nixpkgs.nixlore.dev>
References: <32700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32700#pullrequestreview-83796930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
-rw-r--r-- 1 nixbld nixbld     1486 Dec  8 14:25 example-deps.edn
-rwxr-xr-x 1 nixbld nixbld      321 Dec  8 14:25 install.sh
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273
stripping (with flags -S) in /nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273/libexec  /nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273/bin 
patching script interpreter paths in /nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273
/nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273/bin/clojure: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
/nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273/bin/clj: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-clojure-1.9.0.273.drv-0 in /nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273...
/nix/store/4wg81kjv5h6f4mjzcfgq7dldapk68rm1-clojure-1.9.0.273
```
