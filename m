From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Fri, 13 Jul 2018 15:14:26 +0000
Message-ID: <43486.c404863528@nixpkgs.nixlore.dev>
In-Reply-To: <43486@nixpkgs.nixlore.dev>
References: <43486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43486#issuecomment-404863528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43486&attempt_id=0d37d58c-2479-44ee-8e5c-1f13cb280faa)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.nfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nfs' because:
error: attribute 'nfs' in selection path 'tests.nfs' not found

```
