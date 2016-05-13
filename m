From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zerotier-one: crashing on master
Date: Fri, 13 May 2016 21:41:00 +0000
Message-ID: <15438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15438
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

zerotierone service is crashing on master when connecting to hosts
### Steps to reproduce
1. Update to master (testing at 67d1b8f757d2f10792ebe4c84352129002db385f as of this issue)
2. `services.zerotierone.enable = true`
3. Try sshing to a zerotier host, watch the zerotierone service crash and restart via `journalctl -f -u zerotierone`
## Technical details
- System: 16.09.git.67d1b8f (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09.git.67d1b8f

/cc @sjmackenzie

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15438
