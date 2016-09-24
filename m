From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Python: remove 2.6 and 3.3
Date: Sat, 24 Sep 2016 08:09:21 +0000
Message-ID: <18917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The last maintenance release of Python 2.6 was almost 3 years ago, and that of 3.3 close to 2 years.
A 3.3.7 was planned for February but hasn't seen the light yet.

Since we have 2.7, 3.4, 3.5 and a pre-release of 3.6 I think it is time to move on and get rid of these old versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18917
base-commit: c8dba2581cb449eb6d87968df0edd7f9b62d12eb
