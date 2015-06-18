From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Thu, 18 Jun 2015 14:01:42 +0000
Message-ID: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulseaudio ships an equalizer, `qpaeq`.  This is written in Python using PyQt4.  Unfortunately, as it ships, it cannot be run because the package doesn't depend on Python or PyQt4 and thus, even with those installed, it cannot find them on the path.

Since no other equalizer (that I could find) is available, it would be nice if this could be used, if even in a separate package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8384
