From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.0 -> 4.4.1
Date: Sat, 07 Jul 2018 16:47:15 +0000
Message-ID: <42980.c403228514@nixpkgs.nixlore.dev>
In-Reply-To: <42980@nixpkgs.nixlore.dev>
References: <42980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42980#issuecomment-403228514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42980&attempt_id=108a0b90-6173-4f0e-9e99-270fc0aa167f)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.nagios

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nagios' because:
error: attribute 'nagios' in selection path 'tests.nagios' not found

```
