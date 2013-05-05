From: "modulistic" <modulistic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pstree: version bump from 2.33 to 2.36
Date: Sun, 05 May 2013 20:02:25 +0000
Message-ID: <504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504
X-GitHub-Login: modulistic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tarball for 2.33 is no longer downloadable.

changelog (excerpt from pstree.c):
- Revision 2.36  2013-04-12 11:47:03+02  fred
- Some processes like apache under a recent Linux were listed with UID
- root instead of the correct UID, as they use setuid(). We now read the
- UID from the owner of /proc/PID instead of /proc/PID/stat, as this
- seems to be updated correctly. Thanks to Tom Schmidt
- <tschmidt AT micron.com> for pointing out this bug.
- Revision 2.35  2013-02-28 08:33:02+01  fred
- Added Stan Sieler's fix to my adaption of snprintf fix by Stan Sieler :-)
- Revision 2.34  2013-02-27 16:57:25+01  fred
- Added snprintf fix by Stan Sieler

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504
base-commit: e39ddf321c0966fa6a740c2fddef87eef97a13ca
