From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unzip vulnerable to CVE-2014-9636
Date: Tue, 03 Feb 2015 21:23:19 +0000
Message-ID: <6128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6128
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.redhat.com/show_bug.cgi?id=1184985

"...can result in application crash or other unspecified impact."

Probably the patch linked to from the RedHat bug will fix it easily, but I'm not sure when I'll have time to do it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6128
