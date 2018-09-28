From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopkgs: unstable-2017-12-29 -> 2.0.1
Date: Fri, 28 Sep 2018 18:04:15 +0000
Message-ID: <47464.c425519316@nixpkgs.nixlore.dev>
In-Reply-To: <47464@nixpkgs.nixlore.dev>
References: <47464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47464#issuecomment-425519316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47464&attempt_id=36a61c2c-45bb-4e19-a483-eb05462d744c)

Attempted: gopkgs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2ips2l5mq1i29h3lfyr5bh8ksr767r6y-gopkgs-2.0.1-bin
shrinking /nix/store/2ips2l5mq1i29h3lfyr5bh8ksr767r6y-gopkgs-2.0.1-bin/bin/gopkgs
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ips2l5mq1i29h3lfyr5bh8ksr767r6y-gopkgs-2.0.1-bin/bin
patching script interpreter paths in /nix/store/2ips2l5mq1i29h3lfyr5bh8ksr767r6y-gopkgs-2.0.1-bin
checking for references to /build in /nix/store/2ips2l5mq1i29h3lfyr5bh8ksr767r6y-gopkgs-2.0.1-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/2ips2l5mq1i29h3lfyr5bh8ksr767r6y-gopkgs-2.0.1-bin
```
