From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.statsd: 3.2.1 -> 3.3.0
Date: Wed, 24 Oct 2018 06:21:28 +0000
Message-ID: <48954.c432527766@nixpkgs.nixlore.dev>
In-Reply-To: <48954@nixpkgs.nixlore.dev>
References: <48954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48954#issuecomment-432527766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48954&attempt_id=3e99b468-e686-4261-aaa5-c9bc6847f05a)

Attempted: python36Packages.statsd

Partial log (click to expand)
```
StatsClient.timing works. ... ok
statsd.tests.test_timing_unix_socket
UnixSocketStatsClient.timing works. ... ok
statsd.tests.test_unix_socket_timeout
Timeout on UnixSocketStatsClient should be set on socket. ... ok

----------------------------------------------------------------------
Ran 83 tests in 0.066s

OK
```
