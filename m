From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg programs missing from "command-not-found"
Date: Mon, 28 Dec 2015 08:18:05 +0000
Message-ID: <11996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11996
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ xeyes
xeyes: command not found
$ xclock
xclock: command not found
```

(I expect nix to suggest a command-line to install missing programs.)

Add `meta.platforms = unix` to `generate-expr-from-tarballs.pl`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11996
