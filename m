From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-config-printer missing cairo
Date: Tue, 17 Jan 2017 07:17:10 +0000
Message-ID: <21947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21947
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`system-config-printer` fails to start with error:
```
Traceback (most recent call last):
  File "/nix/store/84iqcxj7ayxqr6jgcbppl9n2i43g5c0f-system-config-printer-1.5.7/share/system-config-printer/system-config-printer.py", line 91, in <module>
    import printerproperties
  File "/nix/store/84iqcxj7ayxqr6jgcbppl9n2i43g5c0f-system-config-printer-1.5.7/share/system-config-printer/printerproperties.py", line 42, in <module>
    import gtkinklevel
  File "/nix/store/84iqcxj7ayxqr6jgcbppl9n2i43g5c0f-system-config-printer-1.5.7/share/system-config-printer/gtkinklevel.py", line 23, in <module>
    import cairo
ImportError: No module named 'cairo'
```
## Technical details

* System: NixOS: `17.03pre98682.f673243 (Gorilla)`
* Nix version: `1.11.5`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21947
