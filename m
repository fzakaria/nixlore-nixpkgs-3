From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-utils vulnerable to CVE-2014-9622
Date: Fri, 06 Feb 2015 05:38:58 +0000
Message-ID: <6193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6193
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.freedesktop.org/show_bug.cgi?id=66670

It's not clear to me how grave this is. But piecing together the various git commits referenced in that bug thread could probably give you a patch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6193
