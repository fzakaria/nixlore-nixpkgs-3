From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Apache configuration improvements
Date: Tue, 25 Aug 2015 06:35:18 +0000
Message-ID: <9435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9435
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Verify configuration with httpd -t
- Some minor editing of option descriptions
- Make Event MPM the default on v2.4 

@edolstra any objections? The config check can be turned off and Event is good starting with kernel 2.6...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9435
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
