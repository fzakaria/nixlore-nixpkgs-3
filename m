From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Wed, 29 Apr 2020 20:37:08 +0000
Message-ID: <86316.r403019336@nixpkgs.nixlore.dev>
In-Reply-To: <86316@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#pullrequestreview-403019336
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Overall in favor of this change. `fish_config` with Python disabled fails, as expected.

EDIT: Closure goes from `190.3M` to `125.5M` with Python disabled, according to `nix path-info -Sh ./result`.

```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/86316
1 package built:
fish
```

@ofborg build fish

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
