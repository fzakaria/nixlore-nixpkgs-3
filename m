From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icon-theme.cache conflicts
Date: Tue, 13 Oct 2015 09:57:10 +0000
Message-ID: <10370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10370
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
collision between ‘/nix/store/nyyx818czsikb4rrw9bijwiyqabd2b2a-synapse-0.2.99.1/share/icons/hicolor/icon-theme.cache’ and ‘/nix/store/8wcfazjsj5a9bdf2fprk9854xxxd296n-hamster-time-tracker-1.04/share/icons/hicolor/icon-theme.cache’;
```

Maybe would be nice to automatically remove all those /usr/share/icons/*/icon-theme.cache files during build process?
In other case always will be packages when someones forgot to remove it.

What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10370
