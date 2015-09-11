From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pecita: download from difference source
Date: Fri, 11 Sep 2015 23:04:32 +0000
Message-ID: <9806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9806
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream URL of the Pecita font is often changed in-place resulting in frequent hash mismatches. With this commit an archived version of the font is used instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9806
base-commit: cb2fcd412a8b38002f7abe629c846d6630b90758
