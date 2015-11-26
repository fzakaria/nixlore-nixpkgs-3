From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.gateone: Fix python packages reference
Date: Thu, 26 Nov 2015 23:40:38 +0000
Message-ID: <11293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11293
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an error that was introduced with https://github.com/NixOS/nixpkgs/commit/d2519c1f160e7cb63a845a5a2f57b340ea8d05aa#diff-2afbba83e1b14f9e0c304c769831a0e2L4168.

See Travis fails like this one: https://travis-ci.org/NixOS/nixpkgs/builds/93419025#L173

cc @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11293
base-commit: 2472e199146b8f693bb2f9975deeb4bdbb968271
