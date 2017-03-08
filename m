From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: catch_conflicts.py is using substantial amounts of cpu
Date: Wed, 08 Mar 2017 19:16:10 +0000
Message-ID: <23647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23647
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm packaging some python and packages that take ~5 seconds to build and test then execute  `catch_conflicts.py` for up to 30s. 

I'm not sure why yet but also don't want to forget about this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23647
