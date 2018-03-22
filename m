From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] weechat: Add plugin to config only if it is used
Date: Thu, 22 Mar 2018 13:01:04 +0000
Message-ID: <37622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37622
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it wasn't possible to build weechat without python support as
the `weechat.python` attribute was used in the config'

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37622
base-commit: 7b539c06297f1ca84e475fb1018fe50114f2447e
