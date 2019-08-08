From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flent: 1.2.2 -> 1.3.0
Date: Thu, 08 Aug 2019 17:55:43 +0000
Message-ID: <66323.c519623578@nixpkgs.nixlore.dev>
In-Reply-To: <66323@nixpkgs.nixlore.dev>
References: <66323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66323#issuecomment-519623578
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: never used `flent` before.

I played around with it locally using the gui.  Seems to work fine, although for e.g. the `bursts1 test I get 

```
19:54:27 ERROR: Runner Ping (ms) UDP EF failed check: No netperf binary found in PATH.
```

But I guess it's better to rely on `netperf` on the path instead of adding all tools for all tests (don't know how many there are) as a dependency
