From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] p7zip: fix build on darwin
Date: Thu, 15 Aug 2013 03:54:30 +0000
Message-ID: <833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/833
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

p7zip was compiling fine, but it was looking for the dll file instead of the so file when working with archives

---
GitHub: https://github.com/NixOS/nixpkgs/pull/833
base-commit: 68469ca342a16b1573c2892fad50b15b6bd649e1
