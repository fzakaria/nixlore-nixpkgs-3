From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httperf: init at 0.9.1
Date: Sun, 29 Jul 2018 16:40:03 +0000
Message-ID: <44095.c408689741@nixpkgs.nixlore.dev>
In-Reply-To: <44095@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095#issuecomment-408689741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44095&attempt_id=1d1717f9-e371-4e28-9fe7-5a0fba6b0eab)

Attempted: httperf

Partial log (click to expand)
```
copied 'src/httperf' -> '/nix/store/c3f6sg9nyrsqw1x9h3p4q26z4drbh054-httperf-0.9.1/bin/httperf'
removed 'src/httperf'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c3f6sg9nyrsqw1x9h3p4q26z4drbh054-httperf-0.9.1
shrinking /nix/store/c3f6sg9nyrsqw1x9h3p4q26z4drbh054-httperf-0.9.1/bin/httperf
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3f6sg9nyrsqw1x9h3p4q26z4drbh054-httperf-0.9.1/bin
patching script interpreter paths in /nix/store/c3f6sg9nyrsqw1x9h3p4q26z4drbh054-httperf-0.9.1
checking for references to /build in /nix/store/c3f6sg9nyrsqw1x9h3p4q26z4drbh054-httperf-0.9.1...
/nix/store/c3f6sg9nyrsqw1x9h3p4q26z4drbh054-httperf-0.9.1
```
