From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/42] Mark packages as broken for 18.03 (generic+x86_64)
Date: Tue, 10 Apr 2018 20:19:40 +0000
Message-ID: <38702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38702
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cleanup for 18.03, see ZHF #36453 - please backport.

Mark remaining packages that haven't built on 18.03 for a while as broken.
This PR only includes packages that don't build on master either, hence it targets master.
Any packages that build on master but not on 18.03 will be dealt with separately.

Packages will be incrementally added here.

/cc @vcunat @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38702
base-commit: 74eef0f0625d2cf696cba730fbcd0dc15d16fb16
