From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Sat, 01 Aug 2015 08:47:59 +0000
Message-ID: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a new option which allows the user to fill a user's home
directory with initial content.

Tested it thoroughly on my system - Worked like a charm :-)

The perl code can possibly be improved - I never wrote any perl before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9073
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
