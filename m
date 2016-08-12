From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] buildbot9 and plugins
Date: Fri, 12 Aug 2016 16:33:29 +0000
Message-ID: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds buildbot9 (v0.9.0rc2) and plugins.  Exposes the following at top level:

```
buildbot
buildbot-worker
buildbot-ui
buildbot-full
buildbot-plugins
```

This also includes assorted python dependencies, as well as the build worker and a couple of common plugins

@bjornfor @domenkozar @lancelotsix @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17699
base-commit: 43a5d30e00380b74f290cb93af67333b484665b2
