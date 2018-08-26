From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Sun, 26 Aug 2018 11:02:38 +0000
Message-ID: <45642.c416030455@nixpkgs.nixlore.dev>
In-Reply-To: <45642@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#issuecomment-416030455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45642&attempt_id=90050826-18d0-4104-bfe7-1ede5015078e)

Attempted: mandoc

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:30 --:--:--     0Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
  0     0    0     0    0     0      0      0 --:--:--  0:00:19 --:--:--     0Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
  0     0    0     0    0     0      0      0 --:--:--  0:00:14 --:--:--     0curl: (6) Could not resolve host: mandoc.bsd.lv
error: cannot download mandoc-1.14.4.tar.gz from any mirror
builder for '/nix/store/fq711vd6ck1s1051l7nfy618cjj9wxfj-mandoc-1.14.4.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/7iwlw45cc809v1nfk33scbvhs7flvcfl-mandoc-1.14.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7iwlw45cc809v1nfk33scbvhs7flvcfl-mandoc-1.14.4.drv' failed
```
