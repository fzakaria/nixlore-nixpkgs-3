From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ati-driver: Fix "Catalyst Control Center"
Date: Tue, 14 Oct 2014 22:43:38 +0000
Message-ID: <4529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4529
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The graphical configuration tool called "amdcccle" failed to start because of qt4/gcc. This fix works for me.

Are you okay with these changes? @MarcWeber @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4529
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
