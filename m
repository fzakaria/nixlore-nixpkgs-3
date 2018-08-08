From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.7.2 -> 1.7.4
Date: Wed, 08 Aug 2018 18:46:31 +0000
Message-ID: <44732.c411511649@nixpkgs.nixlore.dev>
In-Reply-To: <44732@nixpkgs.nixlore.dev>
References: <44732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44732#issuecomment-411511649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44732&attempt_id=376db687-addb-4eca-914a-f4e3a9c439b9)

The following builds were skipped because they don't evaluate on x86_64-linux: opendht

Partial log (click to expand)
```
Cannot nix-instantiate `opendht' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
