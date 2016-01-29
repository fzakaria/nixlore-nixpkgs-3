From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: powertop references /usr/bin/xset
Date: Fri, 29 Jan 2016 07:27:25 +0000
Message-ID: <12662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12662
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `powertop -c` from the current unstable chanel and got this (non-fatal) error message:

```
sh: /usr/bin/xset: No such file or directory
```

That tool is available in $PATH, but at /run/current-system/sw/bin/xset.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12662
