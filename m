From: "geplus" <geplus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: cannot find libxml2 when using inkex.py
Date: Sat, 18 Nov 2017 20:57:30 +0000
Message-ID: <31800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31800
X-GitHub-Login: geplus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
with lots of svg files, I have dis warning that made me unable to work with inkscape, becaus it appears again and again when I close it:

"The fantastic lxml wrapper for libxml2 is required by inkex.py and therefore this extension. Please download and install the latest version from http://cheeseshop.python.org/pypi/lxml/, or install it through your package manager by a command like: sudo apt-get install python-lxml".
(see #3449)
Of course, I've installed python-lxml, but this does not resolve the issue.
If this is a normal message, please make it less annoyng, enabling an option for stop it.

Example image: https://image.flaticon.com/icons/svg/39/39639.svg
Os: Manjaro Linux 64x

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31800
