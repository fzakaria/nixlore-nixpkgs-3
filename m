From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-workbench refers to /bin/bash
Date: Thu, 04 Dec 2014 19:45:19 +0000
Message-ID: <5226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5226
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the Server Administration option of MySQL WorkBench, I obtain that /bin/bash cannot be found, which makes the program go back to its previous state and thus makes that part of the program useless. 

It should be very easy to reproduce (enable mysql, install mysql-workbench, run mysql-workbench as root, add a new connection, go to Server Administration).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5226
