From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrcmp: init at 0.7
Date: Wed, 31 Oct 2018 15:00:59 +0000
Message-ID: <49330.c434721011@nixpkgs.nixlore.dev>
In-Reply-To: <49330@nixpkgs.nixlore.dev>
References: <49330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49330#issuecomment-434721011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49330&attempt_id=958e884c-f425-4adb-aa77-efee664c180a)

Attempted: fstrcmp

Partial log (click to expand)
```
gzipping man pages under /nix/store/hqa86cpgag74aq67an5cwbagcqwcrgal-fstrcmp-0.7-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hqa86cpgag74aq67an5cwbagcqwcrgal-fstrcmp-0.7-man
checking for references to /build in /nix/store/hqa86cpgag74aq67an5cwbagcqwcrgal-fstrcmp-0.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/0ja825h0yz6r28rrvc3fl059z4wzbxkd-fstrcmp-0.7-devman
gzipping man pages under /nix/store/0ja825h0yz6r28rrvc3fl059z4wzbxkd-fstrcmp-0.7-devman/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0ja825h0yz6r28rrvc3fl059z4wzbxkd-fstrcmp-0.7-devman
checking for references to /build in /nix/store/0ja825h0yz6r28rrvc3fl059z4wzbxkd-fstrcmp-0.7-devman...
/nix/store/jblxl4rrcs78pjvj0f11f0a5hc8mh7rz-fstrcmp-0.7
```
