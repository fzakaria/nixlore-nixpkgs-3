From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sat, 28 Apr 2018 00:36:34 +0000
Message-ID: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Libressl comes with the netcat program. This is much more portable and from the exact same source as Debian's version.

/cc @willibutz @ookhoi @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39634
base-commit: ac716155b2b1280447c0e6ee8ef93a5510943f7d
