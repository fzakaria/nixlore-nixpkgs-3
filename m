From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 02:01:31 +0000
Message-ID: <51091.c441869675@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441869675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=06c5a892-b5bf-47f8-845b-6044eafa575d)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/hhq6kpq8lnqd4kkfkiwprjan6kp2c106-php-7.1.24/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/hhq6kpq8lnqd4kkfkiwprjan6kp2c106-php-7.1.24/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hhq6kpq8lnqd4kkfkiwprjan6kp2c106-php-7.1.24...
moving /nix/store/hhq6kpq8lnqd4kkfkiwprjan6kp2c106-php-7.1.24/sbin/* to /nix/store/hhq6kpq8lnqd4kkfkiwprjan6kp2c106-php-7.1.24/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ijcyink1wcg2m2dik0rrpvx2237n0hvc-php-7.1.24-dev
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ijcyink1wcg2m2dik0rrpvx2237n0hvc-php-7.1.24-dev
checking for references to /build in /nix/store/ijcyink1wcg2m2dik0rrpvx2237n0hvc-php-7.1.24-dev...
/nix/store/hhq6kpq8lnqd4kkfkiwprjan6kp2c106-php-7.1.24
/nix/store/07ri5086z0c149j6dir2yqs9n0lkb5lk-php-7.2.12
```
