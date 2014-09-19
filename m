From: "Eternity-Yarr" <Eternity-Yarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] added symlink 'chromium-browser' for xdg-open to work as expected
Date: Fri, 19 Sep 2014 05:53:48 +0000
Message-ID: <4158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4158
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ xdg-open http://google.com
/run/current-system/sw/bin/xdg-open: line 455: firefox: command not found
/run/current-system/sw/bin/xdg-open: line 455: mozilla: command not found
/run/current-system/sw/bin/xdg-open: line 455: epiphany: command not found
/run/current-system/sw/bin/xdg-open: line 455: konqueror: command not found
/run/current-system/sw/bin/xdg-open: line 455: chromium-browser: command not found
/run/current-system/sw/bin/xdg-open: line 455: google-chrome: command not found
/run/current-system/sw/bin/xdg-open: line 455: links2: command not found
/run/current-system/sw/bin/xdg-open: line 455: links: command not found
/run/current-system/sw/bin/xdg-open: line 455: lynx: command not found
/run/current-system/sw/bin/xdg-open: line 455: w3m: command not found
xdg-open: no method available for opening 'http://google.com'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4158
base-commit: e0cd3ac03cfbb6af3afb5b100b7832c5ec444623
