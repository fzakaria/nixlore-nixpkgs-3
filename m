From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.0 -> 0.21.2
Date: Tue, 26 Dec 2017 20:31:56 +0000
Message-ID: <33083.r85588306@nixpkgs.nixlore.dev>
In-Reply-To: <33083@nixpkgs.nixlore.dev>
References: <33083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33083#pullrequestreview-85588306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
**** FAILED: 5 tests, listed below:
**** FAILED: net/TCP.writev
**** FAILED: net/TCP.expect
**** FAILED: net/TCPMute
**** FAILED: net/TCPUnmute
**** FAILED: net/TCPThrottle
Error: couldn't initialise runtime!
make: *** [Makefile:885: test-ci] Error 255
builder for '/nix/store/plxz60ym2db73q50bmby25nirgzbpyly-ponyc-0.21.2.drv' failed with exit code 2
error: build of '/nix/store/plxz60ym2db73q50bmby25nirgzbpyly-ponyc-0.21.2.drv' failed
```
