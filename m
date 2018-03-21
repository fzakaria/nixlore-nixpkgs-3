From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hologram-server module: add cache timeout option
Date: Wed, 21 Mar 2018 17:00:51 +0000
Message-ID: <37585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37585
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of hologram we're using has supported this option for a while, but we didn't expose it through the NixOS module

###### Motivation for this change

I want to adjust the LDAP cache timeout 😄

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37585
base-commit: c932a74b4a2c77b9fead3b560752575f433a745a
