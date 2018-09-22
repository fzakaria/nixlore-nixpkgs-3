From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgtap: 0.98.0 -> 0.99.0
Date: Sat, 22 Sep 2018 18:16:35 +0000
Message-ID: <46980.c423763199@nixpkgs.nixlore.dev>
In-Reply-To: <46980@nixpkgs.nixlore.dev>
References: <46980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46980#issuecomment-423763199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46980&attempt_id=251ad30a-5d73-4b4d-9233-4498229d127c)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.pgjwt

Partial log (click to expand)
```
Cannot nix-instantiate `tests.pgjwt' because:
error: attribute 'pgjwt' in selection path 'tests.pgjwt' not found

```
