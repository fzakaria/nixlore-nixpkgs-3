From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus_2: 2.2.1 -> 2.3.2
Date: Mon, 17 Sep 2018 08:56:02 +0000
Message-ID: <46333.c421933624@nixpkgs.nixlore.dev>
In-Reply-To: <46333@nixpkgs.nixlore.dev>
References: <46333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46333#issuecomment-421933624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46333&attempt_id=7ff47377-4b68-4290-bbab-fab28fee1738)

Attempted: prometheus_2

Partial log (click to expand)
```
shrinking /nix/store/0jr157vyml8c2dirzmh495hsh4jrnnmn-prometheus-2.3.2-bin/bin/prometheus
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jr157vyml8c2dirzmh495hsh4jrnnmn-prometheus-2.3.2-bin/bin
patching script interpreter paths in /nix/store/0jr157vyml8c2dirzmh495hsh4jrnnmn-prometheus-2.3.2-bin
checking for references to /build in /nix/store/0jr157vyml8c2dirzmh495hsh4jrnnmn-prometheus-2.3.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/kg6c2g0g7s8h1bd64hnbgja9d76csxbd-prometheus-2.3.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kg6c2g0g7s8h1bd64hnbgja9d76csxbd-prometheus-2.3.2
checking for references to /build in /nix/store/kg6c2g0g7s8h1bd64hnbgja9d76csxbd-prometheus-2.3.2...
/nix/store/0jr157vyml8c2dirzmh495hsh4jrnnmn-prometheus-2.3.2-bin
```
