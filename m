From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjpeg-turbo
Date: Tue, 05 Feb 2013 10:00:26 +0000
Message-ID: <299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/5e28bf0bdefc502ed041bf36bcaeb8681804815e

I started testing libjpeg-turbo on hydra as system-wide default in the x-updates branch. If you know about any reasons why this might not be suitable into trunk, please comment. I also read several discussion and found nothing that should be a problem for us.

Basic info: http://en.wikipedia.org/wiki/Libjpeg#libjpeg-turbo
There's some FUD but probably not serious: http://www.libjpeg-turbo.org/About/FUD

We can revert per-package in case of problems (contrary to other distros). I don't expect many, as e.g. Fedora uses it system-wide. Also Firefox and Chrome use it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299
