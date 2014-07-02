From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsmasq: upgrade to 2.71, fixed dnsmasq module
Date: Wed, 02 Jul 2014 23:21:47 +0000
Message-ID: <3167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3167
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The module now has systemd config
- Add resolveLocalQueries option which sets up it as a dns server for
  local host (including reasonable setup of resolvconf)
- Add "dnsmasq" user for running daemon
- Enabled dbus and dnssec support for the package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3167
base-commit: 795ae344e35742bc55454643d7479072c622553c
