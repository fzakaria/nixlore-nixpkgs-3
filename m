From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] freetype+fontconfig update
Date: Sat, 23 Sep 2017 15:26:17 +0000
Message-ID: <29704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this won't be hard, but firefox and thunderbird are showing frequent rendering glitches, e.g. colored pixels between characters on the baseline.  I haven't noticed those in other software, though.  And the overall rendering seems slightly improved (to me but the glitches are very annoying).

I'm not sure what to do about this ATM.  /cc @ttuegel (maintainer).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29704
base-commit: 5eb2c7a753b91f56adcf325ba00b27cd79accd27
