From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cairo 1.14.0 causes Racket builds to fail.
Date: Fri, 28 Nov 2014 16:43:44 +0000
Message-ID: <5165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5165
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Racket builds have been failing recently (referenced in #5115), due to a bug in Cairo 1.14.0.

More info:
https://bugs.freedesktop.org/show_bug.cgi?id=85372
http://article.gmane.org/gmane.comp.lang.racket.devel/11246
http://article.gmane.org/gmane.comp.lang.racket.devel/11247

As discussed in the first link, there is an upstream patch to fix Cairo, but it looks like it hasn't made it into a tagged version yet.

cc @vcunat, @rrnewton

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5165
