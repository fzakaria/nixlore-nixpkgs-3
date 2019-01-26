From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoneminder: declarative camera support
Date: Sat, 26 Jan 2019 16:34:40 +0000
Message-ID: <54631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54631
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Zoneminder manages cameras in a database. On NixOS it would be more natural to configure it in `configuration.nix`. 

Since Zoneminder has an API, using https://zoneminder.readthedocs.io/en/stable/api.html#add-a-monitor would be an alternative to direct database access (mentioned at https://github.com/NixOS/nixpkgs/pull/53495#issuecomment-454520965).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54631
