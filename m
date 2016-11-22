From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: add 9.6.1
Date: Tue, 22 Nov 2016 23:04:09 +0000
Message-ID: <20636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20636
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postgresql-9.6.1 builds and runs fine on my NixOS-16.09 system. I tested a few SQL queries.

I also tested if the problem fixed in https://github.com/NixOS/nixpkgs/pull/15470 is still fixed and concluded that postgis builds successfully with this new version of postgresql. 

It would be great if this could be cherry picked on `release-16.09` as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20636
base-commit: 38d77bc86b83f01ef6cd91fa4b6090f5373bc692
