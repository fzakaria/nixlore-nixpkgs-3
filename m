From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.7 -> 1.4.8, drop included patch
Date: Mon, 29 Oct 2018 13:56:10 +0000
Message-ID: <49394.c433918858@nixpkgs.nixlore.dev>
In-Reply-To: <49394@nixpkgs.nixlore.dev>
References: <49394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49394#issuecomment-433918858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49394&attempt_id=4e186170-51df-415a-a8b1-8b3416bfe457)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r423kf8iym1ynpl3q8sjnbsbgyr7gcs4-xapian-1.4.8-man
gzipping man pages under /nix/store/r423kf8iym1ynpl3q8sjnbsbgyr7gcs4-xapian-1.4.8-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r423kf8iym1ynpl3q8sjnbsbgyr7gcs4-xapian-1.4.8-man
checking for references to /build in /nix/store/r423kf8iym1ynpl3q8sjnbsbgyr7gcs4-xapian-1.4.8-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/qfds7p997pv0gk5169n8lhgj4ng88035-xapian-1.4.8-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qfds7p997pv0gk5169n8lhgj4ng88035-xapian-1.4.8-doc
checking for references to /build in /nix/store/qfds7p997pv0gk5169n8lhgj4ng88035-xapian-1.4.8-doc...
/nix/store/v76pp55g06ky9f42vz1rgd1y02cg4ndi-xapian-1.4.8
```
