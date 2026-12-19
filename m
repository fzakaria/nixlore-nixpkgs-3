From: "prbzrg" <prbzrg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion: Include `plasma-welcome` in KDE Plasma module
Date: Sat, 19 Dec 2026 09:08:06 +0000
Message-ID: <604575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604575
X-GitHub-Login: prbzrg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that other distros include `plasma-welcome` in the KDE Plasma meta package, but NixOS doesn't. Albeit, the KDE wiki page about packaging doesn't mention it, so it's not required to have it to “operating system packagers can ship the highest-quality and most complete Plasma session to their users” (quoted from the KDE wiki page).
IMO, it would be beneficial to check and document differences between packages that get installed by NixOS modules for desktop environments and their counterparts in other distros ([some important distros](https://distrowatch.com/dwres.php?resource=major), I don't have any preferences) in a meta issue or another way.

Related links:
Gentoo package:
https://packages.gentoo.org/packages/kde-plasma/plasma-meta/dependencies

Arch package:
https://archlinux.org/packages/extra/any/plasma-meta/

Debian package:
https://packages.debian.org/trixie/plasma-desktop
installed by
https://packages.debian.org/trixie/kde-plasma-desktop
installed by
https://packages.debian.org/trixie/kde-standard

KDE Wiki page:
https://community.kde.org/Distributions/Packaging_Recommendations

CC:
@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604575
