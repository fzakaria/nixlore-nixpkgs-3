From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use case for wine64 vs winewow?
Date: Sun, 15 Jan 2017 21:28:50 +0000
Message-ID: <21913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21913
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent fruitless hours this morning trying to install Steam in my NixOS using wine64 before eventually realizing that I needed to install winewow instead. During the course of my debugging, irc.freenode.net #winehq told me that pure wine64 is not a supported configuration and should not be expected to work.

Is there a use case for pure 64-bit wine over winewow? Should both be packaged in nixpkgs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21913
