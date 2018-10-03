From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.29.0 -> 1.29.1
Date: Wed, 03 Oct 2018 15:49:02 +0000
Message-ID: <47649.c426688640@nixpkgs.nixlore.dev>
In-Reply-To: <47649@nixpkgs.nixlore.dev>
References: <47649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47649#issuecomment-426688640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47649&attempt_id=d54228bb-0fb8-4ed0-ae05-3ce4dec10754)

Attempted: rustc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rbpwrw2lm25avxzjmrhbmpnxk3lz51qf-rustc-1.29.1-man
gzipping man pages under /nix/store/rbpwrw2lm25avxzjmrhbmpnxk3lz51qf-rustc-1.29.1-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rbpwrw2lm25avxzjmrhbmpnxk3lz51qf-rustc-1.29.1-man
checking for references to /build in /nix/store/rbpwrw2lm25avxzjmrhbmpnxk3lz51qf-rustc-1.29.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/2hj4dr36halfd1dn95nrmmpfcahxm6ka-rustc-1.29.1-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2hj4dr36halfd1dn95nrmmpfcahxm6ka-rustc-1.29.1-doc
checking for references to /build in /nix/store/2hj4dr36halfd1dn95nrmmpfcahxm6ka-rustc-1.29.1-doc...
/nix/store/sazlp6x75286c9lnw01qd5xsspdx125v-rustc-1.29.1
```
