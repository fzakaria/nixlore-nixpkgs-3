From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-postfix-exporter: 0.1.1 -> 0.1.2
Date: Fri, 04 May 2018 13:59:16 +0000
Message-ID: <39971.c386610106@nixpkgs.nixlore.dev>
In-Reply-To: <39971@nixpkgs.nixlore.dev>
References: <39971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39971#issuecomment-386610106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39971&attempt_id=8ef29e2d-8702-4996-ba77-87a691f16c30)

Attempted: prometheus-postfix-exporter

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilj2d6x8s4nl1a9iwdr2463jzh1j2ik3-postfix_exporter-0.1.2-bin/bin
patching script interpreter paths in /nix/store/ilj2d6x8s4nl1a9iwdr2463jzh1j2ik3-postfix_exporter-0.1.2-bin
checking for references to /build in /nix/store/ilj2d6x8s4nl1a9iwdr2463jzh1j2ik3-postfix_exporter-0.1.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/lh5qhr957jyaq20dd9wrnivnxr36cbk7-postfix_exporter-0.1.2
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lh5qhr957jyaq20dd9wrnivnxr36cbk7-postfix_exporter-0.1.2
/nix/store/lh5qhr957jyaq20dd9wrnivnxr36cbk7-postfix_exporter-0.1.2/share/go/src/github.com/kumina/postfix_exporter/build_static.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lh5qhr957jyaq20dd9wrnivnxr36cbk7-postfix_exporter-0.1.2...
/nix/store/ilj2d6x8s4nl1a9iwdr2463jzh1j2ik3-postfix_exporter-0.1.2-bin
```
