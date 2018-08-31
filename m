From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Fri, 31 Aug 2018 17:50:33 +0000
Message-ID: <45154.c417741806@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-417741806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=dfd72f95-befd-4554-9e21-966516281aca)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.nfs4

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nfs4' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
