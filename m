From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE5: plasma 5.6 responds slowly
Date: Sat, 14 May 2016 09:17:17 +0000
Message-ID: <15450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15450
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Yesterday I upgraded to Nix master just after the merge with staging. Plasma seems to respond very slow, buttons typically take half a minute before the response occurs. CPU usage is low. Applications behave good, there is no delay with them.

My NetworkManager passwords appear to be gone as well, since I have to enter them again. Actually, I think it's because kwallet doesn't appear to be prompted.
## Technical details
- System: NixOS `16.09.git.bb73e25`

I will try an upgrade to Plasma 5.6.4. and Applications 16.04.1.
cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15450
