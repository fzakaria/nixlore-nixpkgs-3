From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: remove legacy packages
Date: Mon, 07 May 2018 17:26:38 +0000
Message-ID: <40132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40132
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This was split off from #40047. It will remove the out-of-date & hopefully largely unused legacy emacs packages. Trying to make a list of ones to keep, we have found these unavailable in MELPA:

- ProofGeneral
- Any of Drew Adams packages

Interested in what other cases people still use the nongenerated Emacs packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40132
base-commit: 7499e4a5b917227696b7292ae1bd728d6b1978b0
