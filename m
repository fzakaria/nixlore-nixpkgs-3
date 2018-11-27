From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 01:54:15 +0000
Message-ID: <51091.c441868302@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441868302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=9ca1c67f-6f40-4947-af38-6694ddb1fabd)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/02blvi6l3kip7gdhb28pbdy30rj8lgjy-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/02blvi6l3kip7gdhb28pbdy30rj8lgjy-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/02blvi6l3kip7gdhb28pbdy30rj8lgjy-php-7.2.12...
moving /nix/store/02blvi6l3kip7gdhb28pbdy30rj8lgjy-php-7.2.12/sbin/* to /nix/store/02blvi6l3kip7gdhb28pbdy30rj8lgjy-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/fzhk02g4m3kb5bhzj1iyc7wnq8vilinm-php-7.2.12-dev
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fzhk02g4m3kb5bhzj1iyc7wnq8vilinm-php-7.2.12-dev
checking for references to /build in /nix/store/fzhk02g4m3kb5bhzj1iyc7wnq8vilinm-php-7.2.12-dev...
/nix/store/nsss4r7y3adba025syq9wbpkr87mrmd5-php-7.1.24
/nix/store/02blvi6l3kip7gdhb28pbdy30rj8lgjy-php-7.2.12
```
