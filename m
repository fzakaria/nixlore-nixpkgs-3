From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsWithPackages dependency resolution is broken
Date: Fri, 12 Feb 2016 20:26:36 +0000
Message-ID: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone else have trouble with the magit package installed from melpaPackages or melpaStablePackages? When I hit `r`, the menu that pops up is incomplete: there are options, alright, but the keystrokes to choose the actual command to execute are missing.

The pull and push menus have an entry "lambda" that I've never seen before and that looks like a bug:
```
Actions
 <lambda> nil
 p magit-get-push-branch
 u magit-get-upstream-branch
 e elsewhere
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12962
