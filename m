From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phantomjs2 is broken
Date: Sat, 09 Sep 2017 07:29:30 +0000
Message-ID: <29144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29144
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

on current master run `nix-shell -p phantomjs2 --run 'phantomjs --version'`

output is
```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
PhantomJS has crashed. Please read the bug reporting guide at
<http://phantomjs.org/bug-reporting.html> and file a bug report.
Aborted
```
this is also breaking pkgs.fast-cli
https://github.com/NixOS/nixpkgs/issues/28643

## Technical details

* Nix version: 1.11.14
* Nixpkgs version: 5d1a8ecd916893ac377311de4abd5d7043646280
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29144
