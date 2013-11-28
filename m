From: "jozko" <jozko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added openldap user, group and configure service so its not running as root
Date: Thu, 28 Nov 2013 21:37:09 +0000
Message-ID: <1292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1292
X-GitHub-Login: jozko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now also creates /var/db/openldap for BDB files with appropriate permissions and sets permissions on /var/run/slapd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1292
base-commit: 32fbf27bc364ae3e7e233f5adbc142658e5a1346
