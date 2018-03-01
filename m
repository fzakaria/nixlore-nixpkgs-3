From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php70: 7.0.27 -> 7.0.28
Date: Thu, 01 Mar 2018 16:31:12 +0000
Message-ID: <36174.c369649114@nixpkgs.nixlore.dev>
In-Reply-To: <36174@nixpkgs.nixlore.dev>
References: <36174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36174#issuecomment-369649114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36174&attempt_id=09a61f64-9b9f-4fa5-9890-75249a660fc7)

Partial log (click to expand)
```
/nix/store/dhg8ny2vra3pvh0wmcjkjs2wgkx105a7-php-7.0.28/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/dhg8ny2vra3pvh0wmcjkjs2wgkx105a7-php-7.0.28/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/dhg8ny2vra3pvh0wmcjkjs2wgkx105a7-php-7.0.28/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-php-7.0.28.drv-0 in /nix/store/dhg8ny2vra3pvh0wmcjkjs2wgkx105a7-php-7.0.28...
moving /nix/store/dhg8ny2vra3pvh0wmcjkjs2wgkx105a7-php-7.0.28/sbin/* to /nix/store/dhg8ny2vra3pvh0wmcjkjs2wgkx105a7-php-7.0.28/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/x9g4dkmas2vkx8vi5ms8fpmfgarxgjlp-php-7.0.28-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/x9g4dkmas2vkx8vi5ms8fpmfgarxgjlp-php-7.0.28-dev
checking for references to /tmp/nix-build-php-7.0.28.drv-0 in /nix/store/x9g4dkmas2vkx8vi5ms8fpmfgarxgjlp-php-7.0.28-dev...
/nix/store/dhg8ny2vra3pvh0wmcjkjs2wgkx105a7-php-7.0.28
```
