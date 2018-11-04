From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.2.2 -> 2.3.1
Date: Sun, 04 Nov 2018 18:02:59 +0000
Message-ID: <49631.c435691648@nixpkgs.nixlore.dev>
In-Reply-To: <49631@nixpkgs.nixlore.dev>
References: <49631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49631#issuecomment-435691648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49631&attempt_id=c992e670-3971-4405-b11d-1f08bfd123ad)

Attempted: oidentd

Partial log (click to expand)
```
checking for unistd.h... yes
checking for pid_t... yes
checking for size_t... yes
checking whether time.h and sys/time.h may both be included... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
configure: error: No lexer generator found; please install flex
builder for '/nix/store/4iizsax946hwa06d5z92wb7ynsywv84q-oidentd-2.3.1.drv' failed with exit code 1
error: build of '/nix/store/4iizsax946hwa06d5z92wb7ynsywv84q-oidentd-2.3.1.drv' failed
```
