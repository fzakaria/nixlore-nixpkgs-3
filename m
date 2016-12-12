From: "cloudhan" <cloudhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build subversion-1.9.4
Date: Mon, 12 Dec 2016 06:02:57 +0000
Message-ID: <21091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21091
X-GitHub-Login: cloudhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
subversion-1.9.4 has been moved into http://archive.apache.org/dist/subversion/ after subversion-1.9.5 is released, the mirror path should be updated.

### Steps to reproduce
``` bash
nix-env -i subversion
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21091
