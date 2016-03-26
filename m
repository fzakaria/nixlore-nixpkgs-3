From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] django packaging: remove remaining uses of makeOverridable for django-depending packages
Date: Sat, 26 Mar 2016 11:59:53 +0000
Message-ID: <14215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14215
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out these are unnecessary - the only reservation in removing these is breakage of peoples external setups that may be depending onthese packages being overridable. But I suspect I was the only person ever using this...?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14215
base-commit: 1f3b838d51508cb7690542b152749f1def6dac61
