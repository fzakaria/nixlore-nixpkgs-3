From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin bug on Hydra
Date: Sun, 18 Aug 2019 06:59:57 +0000
Message-ID: <66811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66811
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The following build has been failing for 2 weeks on Hydra. https://hydra.nixos.org/build/98372621

@LnL7 and @grahamc were not able to reproduce it.
https://github.com/NixOS/nixpkgs/pull/66381#issuecomment-521007623
https://github.com/NixOS/nixpkgs/pull/66381#issuecomment-521015246

I've merged staging-next into master because the longer we wait the worse the merge conflicts get. But, this is going to block the channels from advancing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66811
