From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libtmux: disable tests failing on darwin
Date: Wed, 23 Dec 2026 09:37:29 +0000
Message-ID: <603184.r6476692870@nixpkgs.nixlore.dev>
In-Reply-To: <603184@nixpkgs.nixlore.dev>
References: <603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603184#pullrequestreview-6476692870
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I rebuilt on `aarch64-darwin`

```bash
❯ ./results/tmuxp-aarch64-darwin/bin/tmuxp --version
tmuxp 1.84.0, libtmux 0.70.0
❯ ./results/tmuxp-aarch64-darwin/bin/tmuxp ls
No workspaces found.

Global workspace directories:
  XDG default: ~/.config/tmuxp (not found)
  Legacy: ~/.tmuxp (not found)
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
