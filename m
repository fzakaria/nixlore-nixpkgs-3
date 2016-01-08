From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jekyll: added rouge for highlighting.
Date: Fri, 08 Jan 2016 03:40:51 +0000
Message-ID: <12227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12227
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to address #12224  issue I was having.  Instead of using the pygments highlighter that is broken it allows for the use of a rub implemented one called rouge.  Unfortunately you still have to configure jekyll to manually use this highlighter but at least its an option.  In future versions of jekyll it is the new default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12227
base-commit: c781d7d88e0e7b144809bc3f063839a9a66a7380
