From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mysql: Import tzdata to MySQL database
Date: Mon, 23 Oct 2017 15:31:08 +0000
Message-ID: <30727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the timezone data need to be installed manually using `mysql_tzinfo_to_sql /usr/share/zoneinfo | mysql -u root mysql` and repeat each time `tzdata` is updated. It would be nice to have it done as a part of the NixOS module.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30727
