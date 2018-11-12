From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.61.1 -> 7.62.0 (security)
Date: Mon, 12 Nov 2018 18:34:04 +0000
Message-ID: <50279.c437984759@nixpkgs.nixlore.dev>
In-Reply-To: <50279@nixpkgs.nixlore.dev>
References: <50279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50279#issuecomment-437984759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50279&attempt_id=176f7115-64ad-4336-80bf-d1d12946b94b)

Attempted: curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/z2dk19f6sahh4m6qqg3nsm2jxfb0nzw0-curl-7.62.0-man
checking for references to /build in /nix/store/z2dk19f6sahh4m6qqg3nsm2jxfb0nzw0-curl-7.62.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/mvq1a2gyr4kym6b6h2qsn3gizdkw95jz-curl-7.62.0-devdoc
gzipping man pages under /nix/store/mvq1a2gyr4kym6b6h2qsn3gizdkw95jz-curl-7.62.0-devdoc/share/man/
patching script interpreter paths in /nix/store/mvq1a2gyr4kym6b6h2qsn3gizdkw95jz-curl-7.62.0-devdoc
checking for references to /build in /nix/store/mvq1a2gyr4kym6b6h2qsn3gizdkw95jz-curl-7.62.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/s21j9bs7xj48kv3vpihh6vzh62jzlf50-curl-7.62.0-debug
patching script interpreter paths in /nix/store/s21j9bs7xj48kv3vpihh6vzh62jzlf50-curl-7.62.0-debug
checking for references to /build in /nix/store/s21j9bs7xj48kv3vpihh6vzh62jzlf50-curl-7.62.0-debug...
/nix/store/jnman3ksmqvd3rynkdgcbsmw0rbbx8ka-curl-7.62.0-bin
```
