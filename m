From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request for fail-safe rollback feature
Date: Sat, 27 Jul 2019 18:51:54 +0000
Message-ID: <65477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65477
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be happy if there was some official/upstreamed functionality for timed automatic rollback - e.g. if an ssh connection fails due to misconfiguration. This would mesh well with NixOS's friendlyness towards "safe changes" - i.e. you can "undo" things.

I did't find a separate issue for this yet, it's pretty much covered by the discussion in https://github.com/NixOS/nixpkgs/issues/34902 but may be a simpler starting point.

Highlights:
https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-366294622
https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-438337876

This would probably be covered by existing rollback scripts, I just want something officially endorsed. My impression is other people also want this it just hasn't been done.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65477
