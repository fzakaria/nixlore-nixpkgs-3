From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropwatch: init at 1.5
Date: Thu, 01 Nov 2018 15:38:36 +0000
Message-ID: <49593.c435081732@nixpkgs.nixlore.dev>
In-Reply-To: <49593@nixpkgs.nixlore.dev>
References: <49593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49593#issuecomment-435081732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49593&attempt_id=724dbf1e-b927-4f26-a44e-421e97ccfdf1)

Attempted: dropwatch

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gb0jfrsvxadpa433qv31p0a2gzr2q4gz-dropwatch-1.5
shrinking /nix/store/gb0jfrsvxadpa433qv31p0a2gzr2q4gz-dropwatch-1.5/bin/dropwatch
gzipping man pages under /nix/store/gb0jfrsvxadpa433qv31p0a2gzr2q4gz-dropwatch-1.5/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gb0jfrsvxadpa433qv31p0a2gzr2q4gz-dropwatch-1.5/bin
patching script interpreter paths in /nix/store/gb0jfrsvxadpa433qv31p0a2gzr2q4gz-dropwatch-1.5
checking for references to /build in /nix/store/gb0jfrsvxadpa433qv31p0a2gzr2q4gz-dropwatch-1.5...
/nix/store/gb0jfrsvxadpa433qv31p0a2gzr2q4gz-dropwatch-1.5
```
