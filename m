From: "jeevcat" <jeevcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.11] nixos/systemd-boot: use a valid version string in boot entries
Date: Mon, 14 Dec 2026 19:48:04 +0000
Message-ID: <602448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602448
X-GitHub-Login: jeevcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214194804.ImhZmykjXDw4Oi9IAcncHLNtEB4Oc2D77vDabwgV9cg@z>

Backport of https://github.com/NixOS/nixpkgs/pull/584625 to `release-26.11`.

To remove a bunch spam in my error logs like:
```
/boot/loader/entries/nixos-N+N.conf:N: Version string 'Generation N NixOS 
```

Cherry-picked from `631492d5f25757c2f02f8e442aa150b360030fad` with `git cherry-pick -x`.

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602448
base-commit: 061c5f4e2952aa56e9e85ade840b03373283ef45
