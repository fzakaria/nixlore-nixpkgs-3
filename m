From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: specify that *Flags are string lists
Date: Wed, 02 Sep 2015 14:51:08 +0000
Message-ID: <9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9607
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current practice is wildly inconsistent:

```
nixpkgs $ egrep -r '(configure|build|install|make)Flags = \[' | wc -l
935
nixpkgs $ egrep -r '(configure|build|install|make)Flags = "' | wc -l
687
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9607
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
