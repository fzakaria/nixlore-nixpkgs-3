From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruplacer: init at 0.4.1
Date: Fri, 08 Nov 2019 23:29:07 +0000
Message-ID: <72971.r314511225@nixpkgs.nixlore.dev>
In-Reply-To: <72971@nixpkgs.nixlore.dev>
References: <72971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72971#pullrequestreview-314511225
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs

Result of `nix-review pr 72971` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- ruplacer

---
```console
$ ./results/ruplacer/bin/ruplacer --color always old new -- test.txt 
Patching test.txt
-- This is old
++ This is new

Would perform 1 replacement on 1 matching file
Re-run ruplacer with --go to write these changes to the filesystem
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
