From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dehydrated: 0.5.0 -> 0.6.1
Date: Wed, 14 Mar 2018 23:24:34 +0000
Message-ID: <37041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37041
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The newer version is needed to support letsencrypt wildcard certificates.

###### Things done

- [X] built on NixOS
- [X] verified version # is 0.6.1
- [X] issued a wildcard certificate from the letsencrypt staging server

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37041
base-commit: 2e87550acedb96e6cad4967749c60a96718ee04b
