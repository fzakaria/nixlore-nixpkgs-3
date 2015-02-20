From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel man page contains incorrect path
Date: Fri, 20 Feb 2015 23:01:00 +0000
Message-ID: <6485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6485
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the FILES section,

   /nix/var/nix/profiles/username/channels

should read

   /nix/var/nix/profiles/per-user/username/channels

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6485
