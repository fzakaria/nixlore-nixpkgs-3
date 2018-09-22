From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgtap: 0.98.0 -> 0.99.0
Date: Sat, 22 Sep 2018 18:17:32 +0000
Message-ID: <46980.c423763269@nixpkgs.nixlore.dev>
In-Reply-To: <46980@nixpkgs.nixlore.dev>
References: <46980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46980#issuecomment-423763269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46980&attempt_id=e5d2753e-6771-4f08-a817-b759a2d7d1ea)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.pgjwt

Partial log (click to expand)
```
Cannot nix-instantiate `tests.pgjwt' because:
error: attribute 'pgjwt' in selection path 'tests.pgjwt' not found

```
