From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-surfboard-exporter: init at 2.0.0
Date: Tue, 01 May 2018 21:08:41 +0000
Message-ID: <31645.c385790987@nixpkgs.nixlore.dev>
In-Reply-To: <31645@nixpkgs.nixlore.dev>
References: <31645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31645#issuecomment-385790987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31645&attempt_id=92d790d3-b116-4582-9b40-a0134ffe9a64)

Attempted: prometheus-surfboard-exporter

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n34lzfiky5aviycxfy5g27azgnrj5qpr-surfboard_exporter-2.0.0-bin/bin
patching script interpreter paths in /nix/store/n34lzfiky5aviycxfy5g27azgnrj5qpr-surfboard_exporter-2.0.0-bin
checking for references to /build in /nix/store/n34lzfiky5aviycxfy5g27azgnrj5qpr-surfboard_exporter-2.0.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/5anw43shi54yjz9x2h8c6xgmfa7xgvna-surfboard_exporter-2.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5anw43shi54yjz9x2h8c6xgmfa7xgvna-surfboard_exporter-2.0.0
/nix/store/5anw43shi54yjz9x2h8c6xgmfa7xgvna-surfboard_exporter-2.0.0/share/go/src/github.com/ipstatic/surfboard_exporter/after_success.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5anw43shi54yjz9x2h8c6xgmfa7xgvna-surfboard_exporter-2.0.0...
/nix/store/n34lzfiky5aviycxfy5g27azgnrj5qpr-surfboard_exporter-2.0.0-bin
```
