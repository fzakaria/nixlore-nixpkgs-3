From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fluent-logger: init at 0.9.3
Date: Mon, 30 Jul 2018 20:25:12 +0000
Message-ID: <44236.c408998117@nixpkgs.nixlore.dev>
In-Reply-To: <44236@nixpkgs.nixlore.dev>
References: <44236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44236#issuecomment-408998117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44236&attempt_id=63cc5751-e3a5-4eaf-a4a4-3fd2c80f2497)

Attempted: python2.pkgs.fluent-logger, python3.pkgs.fluent-logger

Partial log (click to expand)
```
Successfully installed fluent-logger-0.9.3
/build/fluent-logger-0.9.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z286813cr62xxpycs0qhyya1fpj2xvbw-python3.6-fluent-logger-0.9.3
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z286813cr62xxpycs0qhyya1fpj2xvbw-python3.6-fluent-logger-0.9.3/lib
patching script interpreter paths in /nix/store/z286813cr62xxpycs0qhyya1fpj2xvbw-python3.6-fluent-logger-0.9.3
checking for references to /build in /nix/store/z286813cr62xxpycs0qhyya1fpj2xvbw-python3.6-fluent-logger-0.9.3...
/nix/store/v7qknnk9m4ih70ciichddaz44pq4c3lx-python2.7-fluent-logger-0.9.3
/nix/store/z286813cr62xxpycs0qhyya1fpj2xvbw-python3.6-fluent-logger-0.9.3
```
