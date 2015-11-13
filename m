From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: config.wine.release = "staging" leads to an infinite recursion
Date: Fri, 13 Nov 2015 22:13:40 +0000
Message-ID: <11013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11013
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`config.wine.release = "unstable"` works fine.

cc @bendlas 

EDITED: I meant `unstable`, not `staging` works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11013
