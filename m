From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phototonic: qt plugin xcb / qt wrapping broken
Date: Fri, 27 Mar 2020 13:09:35 +0000
Message-ID: <83493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83493
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The next (of the many packages), which was broken by the Qt-wrapper-changes:

phototonic does not work, due to the Qt-wrapper-changes:

**To Reproduce**
```
$ phototonic 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

**Solution**
Check/fix all packages, which were affected by the Qt-wrapper-change.
Otherwise, many more such bugs will linger around... :(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83493
