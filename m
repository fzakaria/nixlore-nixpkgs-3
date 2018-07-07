From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.0 -> 4.4.1
Date: Sat, 07 Jul 2018 16:47:21 +0000
Message-ID: <42980.c403228522@nixpkgs.nixlore.dev>
In-Reply-To: <42980@nixpkgs.nixlore.dev>
References: <42980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42980#issuecomment-403228522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42980&attempt_id=9b8c0237-6e58-447e-9b7f-469b8d96e1f8)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.nagios

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nagios' because:
error: attribute 'nagios' in selection path 'tests.nagios' not found

```
