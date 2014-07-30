From: "anbotero" <anbotero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-env --help" gives Broken pipe warning
Date: Wed, 30 Jul 2014 19:16:35 +0000
Message-ID: <3410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3410
X-GitHub-Login: anbotero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever I enter `nix-env --help`, it displays the man pages, and after I quit, I notice it outputs:

```
gzip: stdout: Broken pipe
```

If I use `man nix-env`, even after I quit, it will come out clean. No additional messages.

Both ways of doing it last status code returned is zero (0).

Also, I tried other `nix-` types of commands, adding `--help`, and those come out of man pages just fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3410
