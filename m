From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: document DNS-01 challenge
Date: Mon, 27 Apr 2020 09:29:53 +0000
Message-ID: <86114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86114
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/77578 introduces DNS-01 challenge support, yet `nixos/modules/security/acme.xml` states only webroot verification is supported.

We should update this file, and add a section explaining how to configure DNS-01 challenges.

cc @m1cr0man

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86114
