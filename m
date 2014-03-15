From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Getting more developers to contribute to Nixpkgs documentation
Date: Sat, 15 Mar 2014 10:45:46 +0000
Message-ID: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order for documentation to be written by different contributors, it has to be trivial to write it. I believe docbook is not appropriate for such task. Markup has to be easy and we don't need something very semantic.

I've made an experiment and converted current docbook to RestructuredText (using pandoc) and generated html documentation with [Sphinx](http://sphinx-doc.org/).

See http://static.domenkozar.com/nixpkgs-manual-sphinx-exp/

For examples of documentation see https://cryptography.io/en/latest/ or http://phpsecurity.readthedocs.org/en/latest/ (note "Edit on Github" button)

Notes:
- some by-hand correction were made (and some typos still need to be fixed)
- Sphinx supports language domains and we could have inline documentation
- conversion was made manually, we could integrate that to build man/pdf/epub/html with Nix for each build

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1960
