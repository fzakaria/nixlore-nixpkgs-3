From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: add module to support it as default shell
Date: Fri, 25 Dec 2015 03:04:45 +0000
Message-ID: <11945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11945
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Patched fish to load /etc/fish/config.fish if it exists (by default,
  it only loads config relative to itself)
- Added fish-foreign-env package to parse the system environment

closes #5331

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11945
base-commit: 37d0947e0cea132b61932c78bddaeb24b5a91bff
