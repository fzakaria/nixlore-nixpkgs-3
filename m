From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update redis to 3.0.2 (now that 3 is stable, squash it into default)
Date: Thu, 04 Jun 2015 16:11:01 +0000
Message-ID: <8176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8176
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include fix for http://benmmurphy.github.io/blog/2015/06/04/redis-eval-lua-sandbox-escape/

I just want to note btw that I'm not using redis in my day job anymore (this is the case since Summer 2014, actually), so there might be people better positioned to act as maintainers (though I definitely still want to help, and having to care about this is a good way to remain involved with the Nix project!)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8176
base-commit: 88f4b75a00855c878624e465e1a83930aaa92858
