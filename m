From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chirp: modernize the expression by using buildPythonApplication
Date: Thu, 28 Nov 2019 18:08:20 +0000
Message-ID: <74518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74518
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was asked to have a look on this since it apparently broke some time ago.

###### Things done
I only built the application. Testing has to be done by someone that actually own and uses HAM radio equipment (cc @hax404).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74518
base-commit: f68abbb1c94d1b2bfbb90cc37e88ad554fbd5a72
