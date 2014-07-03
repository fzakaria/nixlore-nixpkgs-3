From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed settings issue.
Date: Thu, 03 Jul 2014 21:25:28 +0000
Message-ID: <3174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3174
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following warning was shown when I clicked on links:

```
'GLib-GIO-Message: Using the 'memory' GSettings backend. Your settings will not be saved or shared with other applications.'
```

It is fixed in the same way as in 413ebfb and a8f6601.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3174
base-commit: a391b55b31989fc90360d76790b72934769b9287
