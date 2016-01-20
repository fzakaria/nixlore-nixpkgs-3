From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: patch CVE-2016-0728 [security, local privilege escalation]
Date: Wed, 20 Jan 2016 01:23:16 +0000
Message-ID: <12492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12492
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PoC provided successfully escalates privileges from a local user to
root. The vulnerability affects any Linux Kernel version 3.8 and higher.
http://perception-point.io/2016/01/14/analysis-and-exploitation-of-a-linux-kernel-vulnerability-cve-2016-0728/

(Do we have a standard process for security patching at all? I track these fairly closely and patch them on my own systems before they make their way into a nixpkgs PR, but it's hard to test build them all ahead of time.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12492
base-commit: f8ff4691ed10a078edb527dea56a7fc788df81a6
