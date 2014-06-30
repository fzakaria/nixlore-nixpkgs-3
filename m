From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed dwb startup issue
Date: Mon, 30 Jun 2014 12:38:16 +0000
Message-ID: <3142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3142
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves the following issue:

```
'GLib-GIO-Message: Using the 'memory' GSettings backend. Your settings will not be saved or shared with other applications.'
```

in the same way as in 413ebfb2469b394a4f4d48ba3567be3c68344722 and a8f6601fc63336eec82189b1568e4a47c6b67205.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3142
base-commit: 336f1f9d884528ed38aa286de0f00736e5d81ef8
