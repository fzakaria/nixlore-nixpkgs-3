From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.13.6 -> 0.14.1
Date: Mon, 28 Dec 2026 12:25:10 +0000
Message-ID: <600904.r6530308538@nixpkgs.nixlore.dev>
In-Reply-To: <600904@nixpkgs.nixlore.dev>
References: <600904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600904#pullrequestreview-6530308538
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix flake prefetch github:entireio/cli/v0.14.1 --json | jq --raw-output .hash
sha256-M8Iuw9CN1zIn6he5A7ES53i0rjdXfJys7QQvWg9QidY=
```

```console
$ nix hash path --sri "$(nix build --no-link --print-out-paths 'github:NixOS/nixpkgs/refs/pull/600904/head#entire.goModules')"
sha256-3ZK6+QVRwDMqW+0a9YFsxbNDYay3zRJ7o7hXE9MjYgs=
```

Reviewed-by: sheeeng <sheeeng@users.noreply.github.com>
