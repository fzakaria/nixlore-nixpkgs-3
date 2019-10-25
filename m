From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.19.0 -> 1.19.1
Date: Fri, 25 Oct 2019 03:12:33 +0000
Message-ID: <71946.r306963576@nixpkgs.nixlore.dev>
In-Reply-To: <71946@nixpkgs.nixlore.dev>
References: <71946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71946#pullrequestreview-306963576
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
executable seems to work

```
[11 built (1 failed), 3019 copied (1180.0 MiB), 513.6 MiB DL]
error: build of '/nix/store/xp12v9xhv5mhsh6rsmh2nmvb4kn158bv-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71946
1 package failed to build:
codimd

4 package were build:
gitlab gitlab-ee riot-desktop yarn
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
