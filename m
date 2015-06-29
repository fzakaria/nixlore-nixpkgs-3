From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-open: 'http://google.com' no such file or directory
Date: Mon, 29 Jun 2015 21:47:42 +0000
Message-ID: <8564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8564
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` shell
~/nixpkgs> xdg-open 'https://www.google.com/'
/home/philip/.nix-profile/bin/xdg-open: line 672: e/nix/store/yg3d4qnyvb74b4hmw4484cicwk0r74yn-gnugrep-2.21/bin/grep: No such file or directory
xdg-open: file 'https://www.google.com/' does not exist
```

That’s the current output, it doesn’t recognize that it’s a link.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8564
