From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Firefox on Darwin
Date: Sun, 29 Jul 2018 04:19:35 +0000
Message-ID: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is my working attempt to get Firefox working on Darwin/macOS. This will fix #30285.

Unfortunately this is a mass rebuild because of 0078e82ac240d88e3a20afcbf134904cbf920893. Unless there is legitimate reason for leaving it out I will probably just push that commit to staging. Anyway I am still waiting on things here but should be ready to go in a day or two.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44186
base-commit: 7d4efc17a0e942d319707d877cec40798b1f5f96
