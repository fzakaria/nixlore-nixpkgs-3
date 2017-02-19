From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fbterm does not include terminfo definition
Date: Sun, 19 Feb 2017 08:54:11 +0000
Message-ID: <22988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22988
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

fbterm has its own escape sequences for 256 colours. This is mentioned in its manual, saying that one should use the fbterm terminfo definitions to be able to use 256 colours in fbterm. These definitions aren't included by the expression though.



## Technical details

Applies both in master and 16.09; the expression hasn't been modified at all since 2012.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22988
