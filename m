From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-ldap: fixup tests for 2.4.38 update
Date: Mon, 29 May 2017 09:37:59 +0000
Message-ID: <26204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26204
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes python-ldap and dependant packages like radicale & inginious.
I am not too happy with the hacky patch included, but it seems the only option.

- [X] I built radicale & inginious on NixOS, seems ok.

/cc @Fridh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26204
base-commit: 02032dbda4968c7ec65a6ead0e8619792d4a9145
