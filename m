From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mysql.port does nothing
Date: Mon, 02 Dec 2013 10:59:23 +0000
Message-ID: <1315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1315
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an option for specifying the port mysqld listens on. If you read the module it doesn't actually reference the value set in the field when it generates my.cnf. This value, and potentially others, need to be referenced in the config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1315
