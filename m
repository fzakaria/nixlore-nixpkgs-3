From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gutenprint: New version fixes critical issue with some Canon printers
Date: Wed, 02 Aug 2017 09:05:42 +0000
Message-ID: <27869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27869
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The gutenprint printer drivers for some Canon printers had wrong definitions for A4 paper sizes, which caused issues. From the NEWS file in the 5.2.13 version where the issue was fixed.

```
* Changes from 5.2.12

  1) Critical bugfix

     * Correct mis-defined paper type that collided with standard
       A4 paper.  This resulted in some Canon and PCL printers
       mishandling A4 paper.
```

Would this be a candidate for cherry-picking on the 17.03 channel?

See my PR #27867 for the new version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27869
