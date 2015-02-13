From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnumeric: make use of GIO_EXTRA_MODULES in wrapper
Date: Fri, 13 Feb 2015 14:37:46 +0000
Message-ID: <6331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6331
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnumeric gave warnings when starting:

```
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

Made this patch based on #5433.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6331
base-commit: da6abad31a0c490ab40e8efc5bd2dcf63a669dad
