From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ecj: require jdk7 instead of jdk (fix build)
Date: Sun, 26 Jul 2015 21:46:52 +0000
Message-ID: <9010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9010
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ecj build fails in Java 8 due to backwards incompatible changes in the `javax.lang.model` namespace so with this change we specifically ask for a JDK for Java 7.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9010
base-commit: 8129a404f4935626c40360158b9014346d8c3450
