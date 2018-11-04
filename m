From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.2.2 -> 2.3.1
Date: Sun, 04 Nov 2018 18:02:13 +0000
Message-ID: <49631.c435691592@nixpkgs.nixlore.dev>
In-Reply-To: <49631@nixpkgs.nixlore.dev>
References: <49631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49631#issuecomment-435691592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49631&attempt_id=1a6fb5de-1777-49cb-a519-224d1366bd31)

Attempted: oidentd

Partial log (click to expand)
```
checking for unistd.h... yes
checking for pid_t... yes
checking for size_t... yes
checking whether time.h and sys/time.h may both be included... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking build system type... aarch64-unknown-linux-gnu
checking host system type... aarch64-unknown-linux-gnu
configure: error: No lexer generator found; please install flex
builder for '/nix/store/f8nb2hgxw9whqh6zbq1s31vcazvxh6mx-oidentd-2.3.1.drv' failed with exit code 1
error: build of '/nix/store/f8nb2hgxw9whqh6zbq1s31vcazvxh6mx-oidentd-2.3.1.drv' failed
```
