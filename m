From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: init at 0.4.0
Date: Wed, 21 Nov 2018 23:07:30 +0000
Message-ID: <50860.c440842649@nixpkgs.nixlore.dev>
In-Reply-To: <50860@nixpkgs.nixlore.dev>
References: <50860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50860#issuecomment-440842649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50860&attempt_id=bec517ed-cf4b-4f0d-a924-2216414f3dc5)

Attempted: wtf

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/80w58ab3p3yvjwvih7zbx618aliplwj0-wtf-0.4.0-bin
shrinking /nix/store/80w58ab3p3yvjwvih7zbx618aliplwj0-wtf-0.4.0-bin/bin/wtf
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/80w58ab3p3yvjwvih7zbx618aliplwj0-wtf-0.4.0-bin/bin
patching script interpreter paths in /nix/store/80w58ab3p3yvjwvih7zbx618aliplwj0-wtf-0.4.0-bin
checking for references to /build in /nix/store/80w58ab3p3yvjwvih7zbx618aliplwj0-wtf-0.4.0-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/80w58ab3p3yvjwvih7zbx618aliplwj0-wtf-0.4.0-bin
```
