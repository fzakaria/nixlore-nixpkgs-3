From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular: missing gschemas
Date: Sat, 04 Mar 2017 09:02:20 +0000
Message-ID: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Opening a file dialog leads to a crash with:
```
GLib-GIO-ERROR **: No GSettings schemas are installed on the system
```

## Technical details

* System: 17.03 25c590f9 (probably the same on master)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23474
