From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Fri, 20 Jul 2018 16:00:40 +0000
Message-ID: <43844.c406645269@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-406645269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43844&attempt_id=2ea69f49-1732-4655-94cd-a2cf53c59313)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.gitlab

Partial log (click to expand)
```
Cannot nix-instantiate `tests.gitlab' because:
error: attribute 'gitlab' in selection path 'tests.gitlab' not found

```
