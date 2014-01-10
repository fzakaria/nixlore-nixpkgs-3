From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate the possibility of different values of `system` on different OSX versions
Date: Fri, 10 Jan 2014 15:41:57 +0000
Message-ID: <1486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1486
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike Linux, different major versions of OSX seem to come with huge changes that often break backwards compatibility. We should investigate whether these can be eliminated with properly pure builds, and if not we should consider giving each version a different value of `system` if a better solution can't be found.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1486
