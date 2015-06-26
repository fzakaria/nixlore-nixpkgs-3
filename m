From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix: fix recipient_delimiter option
Date: Fri, 26 Jun 2015 12:11:04 +0000
Message-ID: <8520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8520
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 88f4b75a00855c878624e465e1a83930aaa92858 and fixes the
recipientDelimiter config option. Till then the camel case variant was used
while recipient_delimiter would have been right.

Due the revert this will also re-add the recipientDelimiter option within mlmmj.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8520
base-commit: f895960e84e48a8ec2c07452280f76616aafb920
