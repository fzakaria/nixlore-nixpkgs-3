From: "lseppala" <lseppala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql94: enable uuid-ossp on Darwin
Date: Tue, 30 Jun 2015 17:19:49 +0000
Message-ID: <8574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8574
X-GitHub-Login: lseppala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable uuid-ossp in Postgres 9.4 on Darwin, based on documentation section F.44.2 at
http://www.postgresql.org/docs/9.4/static/uuid-ossp.html

Tested build on Darwin (OS X 10.10.3).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8574
base-commit: e46933f5546b23dfea1a586a4abec9de583f582b
