From: "marcinfalkiewicz" <marcinfalkiewicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] firefox: change mimetypes and default icon path
Date: Fri, 13 Feb 2015 19:28:32 +0000
Message-ID: <6332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6332
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed **x-scheme-handler/mailto** form .desktop file. It makes infinite loop of opening tabs, when no other desktop file providing **mailto:** is installed (this should be added to Thunderbird, which is mail client; probably going to do that too).

Second part is changing default icon absolute path to one compatible with spec (so it changes to ones provided by custom icon themes).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6332
base-commit: 7cc7e9b64a3b4e23fd8d23e84d87cdb787155de7
