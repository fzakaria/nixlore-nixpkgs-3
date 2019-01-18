From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sources for ncurses-6.1-20181027 are no longer available on the mirror
Date: Fri, 18 Jan 2019 23:02:39 +0000
Message-ID: <54288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54288
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See pkgs/development/libraries/ncurses/default.nix in master or 18.09. Looks like they archive old versions and 20181027 is not there any more, the earliest is 20181110. So the version in ncurses derivation needs to be updated to at least 20181110, ideally newer to avoid hitting the same issue soon.
Ideally it would be backported to 18.09.

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54288
