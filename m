From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/hibernate: prevent non-deterministic failure on i686
Date: Wed, 19 Sep 2018 08:33:42 +0000
Message-ID: <46882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46882
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix non-deterministic failures, [mostly on i686](https://hydra.nixos.org/job/nixos/release-18.09/nixos.tests.hibernate.i686-linux).

Improve timing. With this, the failures are no longer reproducible on my machine. 

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46882
base-commit: 9cc7be6639d74fa0cc63f36d1cc398f28edf257e
