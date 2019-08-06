From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdirstat: 1.5.90 -> 1.6
Date: Tue, 06 Aug 2019 00:41:51 +0000
Message-ID: <66142.r271067751@nixpkgs.nixlore.dev>
In-Reply-To: <66142@nixpkgs.nixlore.dev>
References: <66142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66142#pullrequestreview-271067751
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gui doesn't seem to work

```
[nix-shell:~/.cache/nix-review/pr-66142]$ ./results/qdirstat/bin/qdirstat
Logging to /tmp/qdirstat-jon/qdirstat.log

FATAL: Could not connect to the display.
```
