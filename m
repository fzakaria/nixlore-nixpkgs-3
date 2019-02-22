From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] writeC: fix finding of libraries
Date: Fri, 22 Feb 2019 17:04:50 +0000
Message-ID: <56203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56203
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fix external libraries support in writers.writeC.

Sadly the tests are missing, since I don't know how to write a c program with an external library. help would be very appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56203
base-commit: bde995ca50145b1144d13aa69a002b6032a46afa
