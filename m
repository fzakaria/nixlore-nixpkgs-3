From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-pkg: add user libs
Date: Thu, 06 Feb 2014 17:38:41 +0000
Message-ID: <1690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1690
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Figured out, that `~/.nix-profile/lib/ghc-7.6.3/package.conf.d` is not included in ghc-pkg list. So if user adds library like `nix-env -i`, it doesn't appears there. Is it only mine problem or it is systemwide?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1690
