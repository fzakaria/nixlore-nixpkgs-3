From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-extras: 5.7.1 -> 6.4.0
Date: Fri, 09 Nov 2018 14:00:12 +0000
Message-ID: <50022.c437367633@nixpkgs.nixlore.dev>
In-Reply-To: <50022@nixpkgs.nixlore.dev>
References: <50022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50022#issuecomment-437367633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50022&attempt_id=862ed36a-f6a2-422f-b6b8-1b5a9f83f264)

Attempted: opensmtpd-extras

Partial log (click to expand)
```
shrinking /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0/libexec/opensmtpd/table-passwd
shrinking /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0/libexec/opensmtpd/table-python
shrinking /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0/libexec/opensmtpd/scheduler-ram
shrinking /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0/libexec/opensmtpd/queue-ram
shrinking /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0/libexec/opensmtpd/queue-stub
gzipping man pages under /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0/libexec
patching script interpreter paths in /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0
checking for references to /build in /nix/store/hrpgqxvckzn4fa18aagc1ag54ayf1x8q-opensmtpd-extras-6.4.0...
```
