From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.5.17 -> 0.6.1
Date: Sun, 14 Oct 2018 12:31:59 +0000
Message-ID: <48397.c429622643@nixpkgs.nixlore.dev>
In-Reply-To: <48397@nixpkgs.nixlore.dev>
References: <48397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48397#issuecomment-429622643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48397&attempt_id=44d47ca4-cd42-4254-bb5d-0195769393b6)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.rambox

Partial log (click to expand)
```
Cannot nix-instantiate `tests.rambox' because:
error: attribute 'rambox' in selection path 'tests.rambox' not found

```
