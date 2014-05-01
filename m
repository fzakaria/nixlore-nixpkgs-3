From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox is built without hardening (NOT recommended for distro packages)
Date: Thu, 01 May 2014 11:00:52 +0000
Message-ID: <2462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2462
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building VirtualBox, it outputs this warning:

```
+++ WARNING +++ WARNING +++ WARNING +++ WARNING +++ WARNING +++ WARNING +++
Hardening is disabled. Please do NOT build packages for distribution with
disabled hardening!
+++ WARNING +++ WARNING +++ WARNING +++ WARNING +++ WARNING +++ WARNING +++
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2462
