From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set `allowUnfree = true` by default and change name
Date: Tue, 12 Feb 2019 01:31:18 +0000
Message-ID: <55616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55616
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Users should be allowed to lock themselves down if they feel vulnerable but this should not be imposed by default. Users decide who they trust.

**Naming**
The naming is inconsistent with the attitude of users when deciding to lock themselves down. Rename this to `restrictUnfree` or `disallowUnfree`.

`restrictUnfree = false;`

Psychologically, imposing `allowUnfree = false` by default is a negative experience, locking the user down, much like Apple locks users' into their App Store and prevents them from using unapproved sources.

**A more accurate approach**
It would be more accurate to have this as a function call, `restrictUnfree` or `restrictUnfree()`. A lisp-like syntax would make sense in this context: `(restrictUnfree)`. Not an easy change, but could be an idea.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55616
