From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: physlock doesn't automatically lock, because it lost the -u option
Date: Mon, 16 Jan 2017 17:35:57 +0000
Message-ID: <21935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21935
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

physlock used to have an option to specify the user that is allowed to unlock, but lost that option now.
I did a PR to upgrade physlock (for other reasons), but I failed to update [physlock.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/physlock.nix#L108).

I think it's just a matter of getting rid of the ``-u userName``, but I'm not sure, so I'm not doing a PR (yet).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21935
