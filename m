From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.5.17 -> 0.6.1
Date: Sun, 14 Oct 2018 12:31:23 +0000
Message-ID: <48397.c429622611@nixpkgs.nixlore.dev>
In-Reply-To: <48397@nixpkgs.nixlore.dev>
References: <48397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48397#issuecomment-429622611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48397&attempt_id=0c6b56b3-95e2-4b25-8796-d9634dfd4efd)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.rambox

Partial log (click to expand)
```
Cannot nix-instantiate `tests.rambox' because:
error: attribute 'rambox' in selection path 'tests.rambox' not found

```
