From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.2 -> 2.3.3
Date: Thu, 30 Aug 2018 16:26:41 +0000
Message-ID: <45794.c417381126@nixpkgs.nixlore.dev>
In-Reply-To: <45794@nixpkgs.nixlore.dev>
References: <45794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45794#issuecomment-417381126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45794&attempt_id=587c4fb1-00f2-433c-9d37-da92e94cfe27)

The following builds were skipped because they don't evaluate on x86_64-linux: wallabag

Partial log (click to expand)
```
Cannot nix-instantiate `wallabag' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
