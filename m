From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: fix man pages collisions
Date: Thu, 08 Aug 2019 10:16:49 +0000
Message-ID: <66317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66317
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This avoids conflicts between man pages of openssl subcommands (for example 'ts' and 'err') man pages and their equivalent top-level command in other packages (respectively man-pages and moreutils).

This is done in ubuntu and archlinux, and possibly many other distros.

###### Things done

- Built on platform(s)
   - [X] NixOS
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66317
base-commit: 2c55b3256c1becb61d76fcea1ecde05d3148a3f6
