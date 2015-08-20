From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System switching overwrites user-set autorepeat
Date: Thu, 20 Aug 2015 11:34:47 +0000
Message-ID: <9364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9364
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve had this occur some times now, that if you do a `nixos-rebuild switch` it resets your autorepeat speed (set in `displayManager.sessionCommands` with `xset r rate <int> <int>`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9364
