From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs: Start documenting library functions in XML
Date: Thu, 04 Oct 2018 02:06:37 +0000
Message-ID: <47837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47837
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Covers assert functions and about half of the attrsets functions.

Some internal consistency around IDs could be improved.

I considered trying to just get them all done first and then PR, but I'm thinking it would be better to get some merged and released now, and then over time we can add more. For example, I could document one function each morning.

Demo: http://gsc.io/nixpkgs-docs/html/#sec-functions-library

Obviously I'd like to backport this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47837
base-commit: a00b7de165ddcd017afae9f6ce90b2312e4d89f0
