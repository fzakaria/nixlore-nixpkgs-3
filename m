From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kythe: init at 0.0.28
Date: Thu, 30 Aug 2018 17:19:00 +0000
Message-ID: <45778.c417398370@nixpkgs.nixlore.dev>
In-Reply-To: <45778@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778#issuecomment-417398370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45778&attempt_id=c04372ac-35f0-434e-a689-d541a26da203)

The following builds were skipped because they don't evaluate on x86_64-linux: kythe

Partial log (click to expand)
```
Cannot nix-instantiate `kythe' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
