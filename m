From: "akc" <akc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree: update to version 1.7.0
Date: Fri, 13 Jun 2014 19:10:30 +0000
Message-ID: <2932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2932
X-GitHub-Login: akc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What prompted this was that the find command of the password manager "pass" currently fails.
The reason it fails is that it uses the flag '--matchdirs' of tree. This flag was introduced in version 1.7.0.

I have only built this on Linux, not BSD or Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2932
base-commit: 13befa3979d6ac98a96880fba9a3239bc333e644
