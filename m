From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput binaries are non-functional (missing python/evdev?)
Date: Fri, 12 Oct 2018 03:56:52 +0000
Message-ID: <48252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48252
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
1. Add `libinput` to your environment packages.

2. `sudo libinput measure touchpad-pressure`:

```
Error: No module named 'evdev'
One or more python modules are missing. Please install those modules and re-run this tool.
```

I'm really not good with python, especially python+nixpkgs. Any suggestions, I can try to fix it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48252
