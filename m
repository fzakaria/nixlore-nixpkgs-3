From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Sun, 23 Sep 2018 18:29:22 +0000
Message-ID: <45574.c423837029@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-423837029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45574&attempt_id=f9007a84-5a52-439c-af33-f166d8f9491a)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.gitlab

Partial log (click to expand)
```
Cannot nix-instantiate `tests.gitlab' because:
error: attribute 'gitlab' in selection path 'tests.gitlab' not found

```
