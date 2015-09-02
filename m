From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] imagemagick: add pkgconfig as a runtime dependency
Date: Wed, 02 Sep 2015 12:35:13 +0000
Message-ID: <9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9604
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the pkgconfig runtime dependency for ImageMagick config scripts:

```
Wand-config --libs 
/run/current-system/sw/bin/Wand-config: line 53: pkg-config: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9604
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
