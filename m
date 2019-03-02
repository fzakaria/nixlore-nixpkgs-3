From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multimc: directory heirarchy is confusing
Date: Sat, 02 Mar 2019 10:34:22 +0000
Message-ID: <56684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56684
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As you can see from https://github.com/NixOS/nixpkgs/pull/55701#issuecomment-464402622
somehow `.so` libs are installed to `bin/` and a `jars` directory as well.

Not sure if this is intentional, but it isn't correct.

Note I'm also assuming that the jars in `bin` are meant for internal use.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56684
