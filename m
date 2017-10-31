From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make sure which and curl are available in the PATH for sbt-extras
Date: Tue, 31 Oct 2017 22:04:26 +0000
Message-ID: <31056.r73338194@nixpkgs.nixlore.dev>
In-Reply-To: <31056@nixpkgs.nixlore.dev>
References: <31056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31056#pullrequestreview-73338194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For system: x86_64-linux

```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lz9qvqj1wlpqig0pbqs5948xm3j8qahz-sbt-extras-77686b3
stripping (with flags -S) in /nix/store/lz9qvqj1wlpqig0pbqs5948xm3j8qahz-sbt-extras-77686b3/bin
patching script interpreter paths in /nix/store/lz9qvqj1wlpqig0pbqs5948xm3j8qahz-sbt-extras-77686b3
/nix/store/lz9qvqj1wlpqig0pbqs5948xm3j8qahz-sbt-extras-77686b3/bin/.sbt-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-sbt-extras-77686b3.drv-0 in /nix/store/lz9qvqj1wlpqig0pbqs5948xm3j8qahz-sbt-extras-77686b3...
/nix/store/lz9qvqj1wlpqig0pbqs5948xm3j8qahz-sbt-extras-77686b3
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
