From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pycurl: Disable tests
Date: Sun, 19 Jan 2020 19:21:21 +0000
Message-ID: <78043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78043
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Tests are very flakey, disable them for now, fixes https://github.com/NixOS/nixpkgs/issues/77304

Ping @FRidh @costrouc 

###### Things done

- [x] Built `python{2,3}Packages.pycurl` successfully on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78043
base-commit: 5ed3474ca5d80840bdeeb5e6072a846eecf8cabb
