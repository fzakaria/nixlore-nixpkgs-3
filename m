From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmeter: 3.3 -> 4.0
Date: Tue, 27 Feb 2018 11:42:13 +0000
Message-ID: <35655.c368847061@nixpkgs.nixlore.dev>
In-Reply-To: <35655@nixpkgs.nixlore.dev>
References: <35655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35655#issuecomment-368847061
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test still has `java` in PATH, if you run it outside, it still misses it:

```console
$ jmeter-shutdown.sh
/nix/store/rz9lbp3i22mj8dcqcpwz4lhlcld3aqpr-jmeter-4.0/bin/.jmeter-shutdown.sh-wrapped: line 24: java: command not found
```
