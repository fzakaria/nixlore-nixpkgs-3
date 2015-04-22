From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mysql socket being 700 directory prevents non root local connections
Date: Wed, 22 Apr 2015 08:28:43 +0000
Message-ID: <7513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7513
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance we could change the permissions of `/run/mysqld` to 711? This would allow non root users to make local connections to mysql.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7513
