From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add asciidocFull (and dblatexFull dependency)
Date: Fri, 04 Oct 2013 21:18:32 +0000
Message-ID: <1043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1043
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I've left the existing dblatex and asciidoc attributes alone and added dblatexFull and asciidocFull instead.

With asciidocFull you can use all the various features of asciidoc without experiencing runtime errors (except missing epubcheck, as commented in the commit).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1043
base-commit: 2e60cd53b74c3648f3da8ba1f7c3008f0e20507d
