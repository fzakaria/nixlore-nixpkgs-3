From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.29 -> 0.30
Date: Wed, 08 Aug 2018 19:20:05 +0000
Message-ID: <44742.c411521652@nixpkgs.nixlore.dev>
In-Reply-To: <44742@nixpkgs.nixlore.dev>
References: <44742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44742#issuecomment-411521652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44742&attempt_id=9b7d00e2-eea6-40f8-8e78-fe26d61fa48d)

The following builds were skipped because they don't evaluate on x86_64-linux: lsscsi

Partial log (click to expand)
```
Cannot nix-instantiate `lsscsi' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
