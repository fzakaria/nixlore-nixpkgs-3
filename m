From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix python LTI
Date: Tue, 21 Jun 2016 21:08:29 +0000
Message-ID: <16407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16407
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, someone updated python.mock right before you merged #16086.
Thanks for your careful reviews.

This fixes lti again, by pinning mock at version 1.0.1.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16407
base-commit: 8491cdff1b9cfbec07415c4ff5f800c704af95d8
