From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.8 -> 1.4.9
Date: Sun, 04 Nov 2018 12:15:19 +0000
Message-ID: <49745.c435664671@nixpkgs.nixlore.dev>
In-Reply-To: <49745@nixpkgs.nixlore.dev>
References: <49745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49745#issuecomment-435664671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49745&attempt_id=68e68749-517c-4612-a43f-b2b65bcc69f5)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ddwaiqc6f9bkal72qdxpqqcv864kf9l0-xapian-1.4.9-man
gzipping man pages under /nix/store/ddwaiqc6f9bkal72qdxpqqcv864kf9l0-xapian-1.4.9-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ddwaiqc6f9bkal72qdxpqqcv864kf9l0-xapian-1.4.9-man
checking for references to /build in /nix/store/ddwaiqc6f9bkal72qdxpqqcv864kf9l0-xapian-1.4.9-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/dcahd1jsazn5vlg0mbbwlbl16jip8hkb-xapian-1.4.9-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dcahd1jsazn5vlg0mbbwlbl16jip8hkb-xapian-1.4.9-doc
checking for references to /build in /nix/store/dcahd1jsazn5vlg0mbbwlbl16jip8hkb-xapian-1.4.9-doc...
/nix/store/vlhsb21rhvzyy5lbs90gzkac737vylf1-xapian-1.4.9
```
