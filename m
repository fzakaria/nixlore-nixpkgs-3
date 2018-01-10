From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra: build but don't cache unfree packages
Date: Wed, 10 Jan 2018 00:41:39 +0000
Message-ID: <33678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33678
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hydra currently only builds "free" packages (not marked with unfree). It may be helpful to also build unfree packages to identify build failures (albeit with low priority as the outputs should not be cached).

Not sure what configuration changes would be required, but it would be helpful.

 https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-217628057

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33678
