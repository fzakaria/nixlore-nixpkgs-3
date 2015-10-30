From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: busybox installs all applets as symlinks by default
Date: Fri, 30 Oct 2015 12:17:43 +0000
Message-ID: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When busybox is installed it installs all applets as symlinks by default. This includes less and other important system utilities, which breaks tools that rely on the full-fledged versions of these. To name an example: nix-env can't display query results anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10716
