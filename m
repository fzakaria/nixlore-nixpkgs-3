From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild overwrites existing files in /etc
Date: Fri, 20 Jan 2017 15:25:38 +0000
Message-ID: <22005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22005
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is implemented currently, nixos-rebuild will overwrite existing files in /etc. Wouldn't it be better if instead of overwriting them, it printed a warning?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22005
