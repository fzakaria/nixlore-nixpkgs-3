From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot module does not allow custom configuration
Date: Thu, 12 Jan 2017 10:26:53 +0000
Message-ID: <21832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21832
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(as far as I can tell) it is not possible to set options like `editor` which is fairly important from a security perspective. I intend to have a go at fixing this myself (if it isn't already fixed in master) later so this is mostly a note to myself and pointing the issue out.

On version 16.09.1389.d7a3160

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21832
