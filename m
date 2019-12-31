From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rsync: Fix perl-substitution in rrsync
Date: Tue, 31 Dec 2019 17:40:07 +0000
Message-ID: <76749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76749
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no (more) perl in /usr/bin

###### Things done

- [x] working with this on my server since 6 months

you can use #76721 to spare you the back-porting work

###### Notify maintainers

cc @peti @ehmry

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76749
base-commit: 1736affb91d60ca49952c68821d8f6f06078f4f5
