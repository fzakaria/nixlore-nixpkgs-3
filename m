From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab cache directory
Date: Mon, 24 Oct 2016 15:12:55 +0000
Message-ID: <19828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19828
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gitlab tries to precompile CSS to path in store. Errors out on 'readonly filesystem'.
### Steps to reproduce

Enable the gitlab module for nixos.

nixos: 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19828
