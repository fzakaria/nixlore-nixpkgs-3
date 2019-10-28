From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coqPackages.coq-extensible-records: support for coq 8.9 and 8.10
Date: Mon, 28 Oct 2019 20:54:41 +0000
Message-ID: <72194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72194
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`coq-extensible-records` can be made to work for recent versions of Coq. Sadly, upstream is not responding to pull requests. This provides support for those Coq versions in the meantime.

###### Things done
- Built on macOS, tested with Coq versions 8.8, 8.9, and 8.10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72194
base-commit: f661393aa43a012c54ac8e9e1fb0c50a7cd53adc
