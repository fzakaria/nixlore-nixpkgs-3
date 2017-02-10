From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically generate unique dhparams.pem for services that need it
Date: Fri, 10 Feb 2017 16:22:40 +0000
Message-ID: <22632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22632
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually generating `dhparams.pem` for services like nginx is error-prone and undermines the beautify of declarative configuration. It would be very helpful if services like nginx could generate their own `dhparams.pem` on first initialization. This is especially helpful in the context of large deployments (with nixops, for example) where generating separate params for each server is very tedious.

cc @grahamc @Ekleog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22632
