From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] parallel: no dependency on `procps` on Darwin
Date: Fri, 11 Sep 2015 09:16:20 +0000
Message-ID: <9789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9789
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #9592 

`parallel` is also required for building go packages.

This does not implement @copumpkin's suggestion in #9592. Instead it's a temporary workaround until a logical `ps` attribute is provided (I'm not confident enough for this suggestion just yet).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9789
base-commit: e62b38bee8ab8f19ee94d0edfb6e819dbe6fdd00
