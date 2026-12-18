From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.43.0 -> 0.45.0
Date: Fri, 18 Dec 2026 07:20:09 +0000
Message-ID: <603920.r6406311460@nixpkgs.nixlore.dev>
In-Reply-To: <603920@nixpkgs.nixlore.dev>
References: <603920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603920#pullrequestreview-6406311460
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

tested on aarch64-linux.

```bash
❯ nix build github:r-ryantm/nixpkgs/db2a630cef4b45c67b934a46e4d0af031f8986d7#regal

❯ ./result/bin/regal version 
Version:       0.45.0
Go Version:    go1.27.4
OPA Version:   1.23.3
Platform:      linux/arm64
Commit:        0.45.0
Timestamp:     unknown
Installed via: unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
