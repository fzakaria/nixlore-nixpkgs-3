From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: option proposal: programs.defaultBrowser = "${pkgs.firefox}/bin/firefox";
Date: Wed, 18 Jul 2018 12:14:52 +0000
Message-ID: <43733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43733
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It should be possible to define a default system browser (Debian has `sensible-browser` for that). This setting can then be used by other modules.

Example interface:
```
 programs.defaultBrowser = "${pkgs.firefox}/bin/firefox"; # or perhaps just plain "firefox" or both.
```

It depends on the use case when "firefox" is better or "${pkgs.firefox}/bin/firefox". Perhaps we should just have both options.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43733
