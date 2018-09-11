From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: 6.1.4 -> 6.4.2
Date: Tue, 11 Sep 2018 08:40:27 +0000
Message-ID: <46474.c420195010@nixpkgs.nixlore.dev>
In-Reply-To: <46474@nixpkgs.nixlore.dev>
References: <46474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46474#issuecomment-420195010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46474&attempt_id=ca2fafce-fddf-448f-ac57-f6a210177bbc)

Attempted: datadog-agent

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin
shrinking /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin/bin/py-launcher
shrinking /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin/bin/dogstatsd
shrinking /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin/bin/.agent-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin/lib  /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin/bin
patching script interpreter paths in /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin
checking for references to /build in /nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/z80vnq5jvnw2fn5kaspz4jllnr4kbmf9-datadog-agent-6.4.2-bin
```
